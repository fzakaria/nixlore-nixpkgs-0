From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] socket-vmnet: init at 1.2.2; minikube: add socket_vmnet support
Date: Sat, 18 Jul 2026 12:24:19 +0000
Message-ID: <543157.rc3608352507@nixpkgs.nixlore.dev>
In-Reply-To: <543157.rc3608275096@nixpkgs.nixlore.dev>
References: <543157@nixpkgs.nixlore.dev> <543157.rc3608275096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543157#discussion_r3608352507
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/socket_vmnet/package.nix b/pkgs/by-name/so/socket_vmnet/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "socket_vmnet";

Thanks for raising this, @SuperSandro2000, yet`pkgs/README.md` states in [section "Package naming"](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming) that:
> […] the pname attribute […] _should_ be identical to the upstream package name.

Where is the contradicting normalisation documented?
