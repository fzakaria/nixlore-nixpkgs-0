From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cortex-command-community-project: 6.2.2 -> 6.2.2-nightly-2025-11-30
Date: Tue, 02 Dec 2025 12:49:13 +0000
Message-ID: <462037.rc2581027796@nixpkgs.nixlore.dev>
In-Reply-To: <462037.patch.e224b4f91809@nixpkgs.nixlore.dev>
References: <462037@nixpkgs.nixlore.dev> <462037.patch.e224b4f91809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462037#discussion_r2581027796
X-GitHub-Login: Aleksanaa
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

```suggestion
  version = "6.2.2-unstable-2025-11-30";
```
