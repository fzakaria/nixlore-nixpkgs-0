From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-screen-recorder: 5.13.9 -> 6.0.1
Date: Mon, 20 Jul 2026 10:58:15 +0000
Message-ID: <543541.rc3613741036@nixpkgs.nixlore.dev>
In-Reply-To: <543541.patch.dc52dcfe2adf@nixpkgs.nixlore.dev>
References: <543541@nixpkgs.nixlore.dev> <543541.patch.dc52dcfe2adf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543541#discussion_r3613741036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
> @@ -58,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
>      libxi
>      libxrandr
>      libxfixes
> +    libjpeg_turbo

Do we really need it in buildInputs?
