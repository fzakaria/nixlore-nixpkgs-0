From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joystickwake: 0.4.2 -> 0.5.1
Date: Mon, 20 Apr 2026 15:23:38 +0000
Message-ID: <511666.rc3111759313@nixpkgs.nixlore.dev>
In-Reply-To: <511666.rc3111572666@nixpkgs.nixlore.dev>
References: <511666@nixpkgs.nixlore.dev> <511666.rc3111572666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511666#discussion_r3111759313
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

With that said, this change is not intended to block this PR, just an attempt to follow modern best practice.
