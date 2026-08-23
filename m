From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guix: 1.5.0 -> 1.5.0-unstable-2026-08-23
Date: Sun, 23 Aug 2026 21:05:47 +0000
Message-ID: <555822.rc3839597022@nixpkgs.nixlore.dev>
In-Reply-To: <555822.rc3839559905@nixpkgs.nixlore.dev>
References: <555822@nixpkgs.nixlore.dev> <555822.rc3839559905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555822#discussion_r3839597022
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guix/package.nix b/pkgs/by-name/gu/guix/package.nix
> @@ -40,18 +40,15 @@
>  }:
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "guix";
> -  version = "1.5.0";
> +  version = "1.5.0-unstable-2026-08-23";
> +  rev = "bf8a5bce1bdbddc2a0097e153ef06210d637e398";

@drupol I tried that in https://github.com/NixOS/nixpkgs/commit/cfd0ed76e1b75c6eef12f87d06c975630c81e244 and got `error: attribute 'rev' missing` in https://github.com/NixOS/nixpkgs/pull/555822#discussion_r3839516643
