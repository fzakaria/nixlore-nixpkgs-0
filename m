From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yaml-cpp: 0.8.0 -> 0.9.0
Date: Sun, 06 Sep 2026 16:22:29 +0000
Message-ID: <560590.rc3944551556@nixpkgs.nixlore.dev>
In-Reply-To: <560590.rc3944546524@nixpkgs.nixlore.dev>
References: <560590@nixpkgs.nixlore.dev> <560590.rc3944546524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560590#discussion_r3944551556
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaml-cpp/package.nix b/pkgs/by-name/ya/yaml-cpp/package.nix
> @@ -2,38 +2,22 @@
> [...]
> +  version = "0.9.0";
>  
>    src = fetchFromGitHub {
>      owner = "jbeder";
>      repo = "yaml-cpp";
> -    rev = finalAttrs.version;
> -    hash = "sha256-J87oS6Az1/vNdyXu3L7KmUGWzU0IAkGrGMUUha+xDXI=";
> +    rev = "yaml-cpp-${finalAttrs.version}";

done
