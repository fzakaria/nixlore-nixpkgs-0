From: "gileri" <gileri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cortex-command-community-project: 6.2.2 -> 6.2.2-nightly-2025-11-30
Date: Wed, 03 Dec 2025 21:43:39 +0000
Message-ID: <462037.rc2586708017@nixpkgs.nixlore.dev>
In-Reply-To: <462037.rc2581027796@nixpkgs.nixlore.dev>
References: <462037@nixpkgs.nixlore.dev> <462037.rc2581027796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462037#discussion_r2586708017
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cortex-command-community-project/package.nix b/pkgs/by-name/co/cortex-command-community-project/package.nix
> @@ -4,38 +4,37 @@
> [...]
> +  tracy,
>    onetbb,
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "cortex-command-community-project";
> -  version = "6.2.2";
> +  version = "6.2.2-nightly-2025-11-30";

Fixed, thanks.
