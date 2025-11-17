From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl*: update rtl88x2bu and mark broken on kernel 6.17
Date: Mon, 17 Nov 2025 15:53:51 +0000
Message-ID: <462453.rc2534629280@nixpkgs.nixlore.dev>
In-Reply-To: <462453.patch.f15f53f89c92@nixpkgs.nixlore.dev>
References: <462453@nixpkgs.nixlore.dev> <462453.patch.f15f53f89c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462453#discussion_r2534629280
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl88x2bu/default.nix b/pkgs/os-specific/linux/rtl88x2bu/default.nix
> @@ -9,13 +9,13 @@
> [...]
> +  version = "${kernel.version}-unstable-2025-05-29";
>  
>    src = fetchFromGitHub {
>      owner = "morrownr";
>      repo = "88x2bu-20210702";
> -    rev = "62f3a86a2687fe98bd441e0aff5adf87d95c238a";
> -    hash = "sha256-gQWk1nhtT0W2dY5uQitWabBGEDfZpmJAoJg+j2ndO00=";
> +    rev = "fe48647496798cac77976e310ee95da000b436c9";

https://github.com/morrownr/88x2bu-20210702/compare/62f3a86a2687fe98bd441e0aff5adf87d95c238a...fe48647496798cac77976e310ee95da000b436c9
