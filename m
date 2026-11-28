From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faust2: add update script, 2.85.9 -> 2.88.0
Date: Sat, 28 Nov 2026 07:37:18 +0000
Message-ID: <594326.rc4726047306@nixpkgs.nixlore.dev>
In-Reply-To: <594326.rc4726044274@nixpkgs.nixlore.dev>
References: <594326@nixpkgs.nixlore.dev> <594326.rc4726044274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594326#discussion_r4726047306
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faust2/package.nix b/pkgs/by-name/fa/faust2/package.nix
> @@ -19,17 +19,18 @@
>    which,
>    ncurses,
>    fetchpatch,

Nit: fetchpatch is unused, unrelated to the PR but we could drop it if it is not needed anymore.
