From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] minimal-bootstrap: lots of updates
Date: Sun, 05 Oct 2025 00:56:59 +0000
Message-ID: <448701.rc2404224858@nixpkgs.nixlore.dev>
In-Reply-To: <448701.patch.6bcba60b3dde@nixpkgs.nixlore.dev>
References: <448701@nixpkgs.nixlore.dev> <448701.patch.6bcba60b3dde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448701#discussion_r2404224858
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/musl.nix b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/musl.nix
> @@ -12,7 +11,7 @@
>  let
>    pname = "tinycc-musl";
>    # next commit introduces use of realpath (unsupported in mes-libc)
> -  version = "unstable-2023-07-10";

This is for accuracy, as according to commit logs, this commit was actually on 2023-07-31, not 2023-07-10. The build has not changed in any way.
