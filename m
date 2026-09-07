From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typescript_7: remove $out/bin/tsgo
Date: Mon, 07 Sep 2026 15:51:25 +0000
Message-ID: <560917.c5573048122@nixpkgs.nixlore.dev>
In-Reply-To: <560917@nixpkgs.nixlore.dev>
References: <560917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560917#issuecomment-5573048122
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the warning for `typescript-go` is too weak if we make this change. Perhaps replace it with `throw`?

https://github.com/NixOS/nixpkgs/blob/d73a2a4aa360308f9fe773efa46dcb4e71bbe7a9/pkgs/top-level/aliases.nix#L2557
