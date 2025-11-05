From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jumanpp: 2.0.0-rc3 -> 2.0.0-rc4
Date: Wed, 05 Nov 2025 07:02:42 +0000
Message-ID: <454249.rc2493252362@nixpkgs.nixlore.dev>
In-Reply-To: <454249.rc2492803460@nixpkgs.nixlore.dev>
References: <454249@nixpkgs.nixlore.dev> <454249.rc2492803460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454249#discussion_r2493252362
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jumanpp/package.nix b/pkgs/by-name/ju/jumanpp/package.nix
> @@ -8,40 +8,26 @@
> [...]
> -    url = "https://github.com/ku-nlp/${pname}/releases/download/v${version}/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-ASdr6qbkSe71M7QmuuwidCa4xQhDVoXBJ2XqvSY53pQ=";
> +    url = "https://github.com/ku-nlp/jumanpp/releases/download/v${finalAttrs.version}/jumanpp-${finalAttrs.version}.tar.xz";
> +    hash = "sha256-qyy0mTBrH3y8OBIVXuTHIDV+AbQIvCIA7rzhbI2b8y8=";
>    };
>  
> -  patches = [
> -    ./0001-Exclude-all-tests-from-the-build.patch

I appreciate the feedback, changes applied.
