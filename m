From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptagon: move override to package.nix
Date: Wed, 25 Feb 2026 00:22:36 +0000
Message-ID: <493748.r3851187789@nixpkgs.nixlore.dev>
In-Reply-To: <493748@nixpkgs.nixlore.dev>
References: <493748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493748#pullrequestreview-3851187789
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, looks good!

(Similar by-name changes involving ocaml resulted in a failure for the static package, in this case `pkgsStatic.heptagon`, but it was already failing for this package so let's not bother with it. See https://github.com/NixOS/nixpkgs/issues/490310 for more details.)

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
