From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joystickwake: 0.4.2 -> 0.5.1
Date: Mon, 20 Apr 2026 15:21:36 +0000
Message-ID: <511666.rc3111746619@nixpkgs.nixlore.dev>
In-Reply-To: <511666.rc3111572666@nixpkgs.nixlore.dev>
References: <511666@nixpkgs.nixlore.dev> <511666.rc3111572666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511666#discussion_r3111746619
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joystickwake/package.nix b/pkgs/by-name/jo/joystickwake/package.nix
> @@ -1,26 +1,26 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner = "foresto";
> +  src = fetchFromCodeberg {
> +    owner = "forestix";
>      repo = "joystickwake";
>      tag = "v${finalAttrs.version}";
> -    sha256 = "sha256-vSvIpbcDIbRyitVjx3wNSxt5vTIZ9/NPWokOJt0p6oQ=";
> +    sha256 = "sha256-YIHG8oP9vA4eAp8ZK5wW3FjG/sJvkmG3MyPSwF/hQX4=";

Also, since `fetchFromCodeberg` inherits its hash-attribute semantics from `fetchurl`, the same recommendation applies,  the manual explicitly classifies `sha256` as a backwards-compatibility attribute and recommends `hash` instead: https://nixos.org/manual/nixpkgs/unstable/#sec-pkgs-fetchers-fetchurl-inputs

> It is recommended that you use the hash attribute instead of the other hash-specific attributes that exist for backwards compatibility.
