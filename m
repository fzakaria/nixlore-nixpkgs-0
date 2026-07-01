From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Wed, 01 Jul 2026 06:16:06 +0000
Message-ID: <442904.r4606212565@nixpkgs.nixlore.dev>
In-Reply-To: <442904@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#pullrequestreview-4606212565
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

really good work with this :-)

2 issues in the comments below, alongside a small nitpick:

when launching a binary in a script, instead of `${package}/bin/package` do `${lib.meta.getExe package}` and instead of stuff like `${coreutils}/bin/something` do `${getExe' coreutils "something"}`
