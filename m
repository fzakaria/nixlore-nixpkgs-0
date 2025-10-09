From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedink: 1.08.20121209 -> 109.6, add maintainer
Date: Thu, 09 Oct 2025 18:40:35 +0000
Message-ID: <448928.rc2417666665@nixpkgs.nixlore.dev>
In-Reply-To: <448928.rc2417576573@nixpkgs.nixlore.dev>
References: <448928@nixpkgs.nixlore.dev> <448928.rc2417576573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448928#discussion_r2417666665
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedink/package.nix b/pkgs/by-name/fr/freedink/package.nix
> @@ -2,64 +2,105 @@
> [...]
>    intltool,
>    fontconfig,
>    libzip,
>    zip,
>    zlib,
> +  glm,
> +  cxxtest,
> +  help2man,

Sorry for the mess! I was unsure where was the best place for each new dependencies so I left them at the end. I reordered the lists in alphabetical order now, is it better? Thank you for the review.
