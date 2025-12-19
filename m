From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipopt: add optional dependencies back
Date: Fri, 19 Dec 2025 22:03:03 +0000
Message-ID: <472511.rc2636422759@nixpkgs.nixlore.dev>
In-Reply-To: <472511.rc2636309852@nixpkgs.nixlore.dev>
References: <472511@nixpkgs.nixlore.dev> <472511.rc2636309852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472511#discussion_r2636422759
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/ipopt/package.nix b/pkgs/by-name/ip/ipopt/package.nix

Ok I added a comment. I also put `out` next in the `output`s list so that if `bin` is missing, `nix-build -A ipopt` will give you the `out` output.
