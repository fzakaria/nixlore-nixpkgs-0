From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yaml-cpp: 0.8.0 -> 0.9.0
Date: Sun, 06 Sep 2026 18:09:02 +0000
Message-ID: <560590.rc3944825323@nixpkgs.nixlore.dev>
In-Reply-To: <560590.rc3944809794@nixpkgs.nixlore.dev>
References: <560590@nixpkgs.nixlore.dev> <560590.rc3944809794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560590#discussion_r3944825323
X-GitHub-Login: OPNA2608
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

(Not a blocking to me, I'd be fine with leaving it as-is and doing a follow-up myself. The `cmakeFlags` could also use some `lib.strings.cmakeBool` touch-ups…)
