From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: remove unused pcre dependency
Date: Sun, 28 Jun 2026 17:41:54 +0000
Message-ID: <536353.c4826886610@nixpkgs.nixlore.dev>
In-Reply-To: <536353@nixpkgs.nixlore.dev>
References: <536353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536353#issuecomment-4826886610
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think only swig and glib indirectly uses pcre2 and that is why it is in their installation script.
Might be worthwhile removing entirely and see if things build.

Another data point: It is not in their default.nix
https://github.com/The-OpenROAD-Project/OpenROAD/blob/master/default.nix
