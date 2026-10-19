From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] srelay: 0.4.8 -> 0.4.9, add enovamaker as maintainer
Date: Mon, 19 Oct 2026 03:50:16 +0000
Message-ID: <575793.rc4310165871@nixpkgs.nixlore.dev>
In-Reply-To: <575793.patch.ea0aee4cb8cd@nixpkgs.nixlore.dev>
References: <575793@nixpkgs.nixlore.dev> <575793.patch.ea0aee4cb8cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575793#discussion_r4310165871
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sr/srelay/package.nix b/pkgs/by-name/sr/srelay/package.nix
> @@ -31,5 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
>      # never built on aarch64-linux since first introduction in nixpkgs
>      broken = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;
>      mainProgram = "srelay";
> +    maintainers = with lib.maintainers; [ enovamaker ];

Should be in a separate commit.
