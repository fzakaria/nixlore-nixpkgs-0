From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Wed, 04 Mar 2026 17:30:20 +0000
Message-ID: <496253.rc2885119759@nixpkgs.nixlore.dev>
In-Reply-To: <496253.rc2884682376@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev> <496253.rc2884682376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#discussion_r2885119759
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/update.sh b/pkgs/by-name/he/helix/update.sh

Rethinking about this I'm not sure it's correct, let's say that `25.07.2` is out now, if the update script is executed only for `helix-unwrapped` then `helix` will end by using its source with the grammars versions from the `25.07.1`.

This situation can really happen if @r-ryantm bumps `helix-unwrapped` but not `helix`.

Frankly I don't know how I would solve it, have to think about it. Perhaps it should be the `helix-unwrapped`'s update script which updates also the `helix/grammars.json` file?
