From: "skwig" <skwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freelens: init at 1.10.3
Date: Sat, 25 Jul 2026 12:10:55 +0000
Message-ID: <537587.rc3650143291@nixpkgs.nixlore.dev>
In-Reply-To: <537587.rc3650109476@nixpkgs.nixlore.dev>
References: <537587@nixpkgs.nixlore.dev> <537587.rc3650109476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537587#discussion_r3650143291
X-GitHub-Login: skwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freelens/package.nix b/pkgs/by-name/fr/freelens/package.nix
> @@ -0,0 +1,217 @@
> [...]
> +      "$out/Applications/Freelens.app/Contents/Resources"
> +    else
> +      throw "unsupported platform: ${stdenv.hostPlatform.parsed.kernel.name}";
> +
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "freelens";
> +  version = "1.10.2";

Bumped freelens to 1.10.3 and freelens-k8s-proxy to 1.8.0 :)
