From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gerbera: 3.0.0 -> 3.2.1
Date: Fri, 18 Sep 2026 11:05:05 +0000
Message-ID: <555878.rc4046141136@nixpkgs.nixlore.dev>
In-Reply-To: <555878.patch.1f8fd82845e0@nixpkgs.nixlore.dev>
References: <555878@nixpkgs.nixlore.dev> <555878.patch.1f8fd82845e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555878#discussion_r4046141136
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gerbera/package.nix b/pkgs/by-name/ge/gerbera/package.nix
> @@ -123,15 +126,26 @@ let
> [...]
>      repo = "gerbera";
>      owner = "gerbera";
>      rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-dszd4WSTjOWwLNha0yq1gtC5kxCrJMhnnhKYaor8JyU=";
> +    sha256 = "sha256-6GEJjX0wDjwXHGgn5d0UOdAyPXS5jekDuI2SY82vOtM=";
>    };
>  
> +  patches = [

add a comment explaining what the patches do, e.g.
```suggestion
  patches = [
    # next 2 patches fix build with newer gcc versions
```
