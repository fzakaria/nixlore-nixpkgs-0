From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.triton-bin: 3.4.0 -> 3.5.0
Date: Wed, 29 Oct 2025 09:11:35 +0000
Message-ID: <456607.rc2472233746@nixpkgs.nixlore.dev>
In-Reply-To: <456607.patch.93b3fe8fe093@nixpkgs.nixlore.dev>
References: <456607@nixpkgs.nixlore.dev> <456607.patch.93b3fe8fe093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456607#discussion_r2472233746
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/bin.nix b/pkgs/development/python-modules/triton/bin.nix
> @@ -63,6 +63,9 @@ buildPythonPackage rec {
>        mit
>      ];
>      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> -    maintainers = with lib.maintainers; [ junjihashimoto ];
> +    maintainers = with lib.maintainers; [
> +      GaetanLepage
> +      junjihashimoto

cc @junjihashimoto
