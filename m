From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] botan3: 3.10.0 -> 3.11.0
Date: Tue, 17 Mar 2026 08:57:43 +0000
Message-ID: <500384.rc2945280666@nixpkgs.nixlore.dev>
In-Reply-To: <500384.rc2940660123@nixpkgs.nixlore.dev>
References: <500384@nixpkgs.nixlore.dev> <500384.rc2940660123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500384#discussion_r2945280666
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qo/qownnotes/package.nix b/pkgs/by-name/qo/qownnotes/package.nix
> @@ -19,13 +19,18 @@
> [...]
>      url = "https://github.com/pbek/QOwnNotes/releases/download/v${finalAttrs.version}/qownnotes-${finalAttrs.version}.tar.xz";
> -    hash = "sha256-bweV/rDRZIm7QJr9RwcycMOYti5nZGAClvAgA4KsPP4=";
> +    hash = "sha256-g4lLGNVEN6w5BQdVhGXq9qMOs71v72kVQMBgVVTo49M=";
>    };
>  
> +  patches = [
> +    # tracked in https://github.com/pbek/QOwnNotes/pull/3500
> +    ./0001-fix-build-with-Botan-3.11.0.patch

Thanks for this. PR was updated accordingly.
