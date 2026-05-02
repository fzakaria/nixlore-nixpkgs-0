From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mullvad-vpn: {2025.14 -> 2026.1, add jackr, airone01 as maintainers, modernize}
Date: Sat, 02 May 2026 10:30:18 +0000
Message-ID: <513943.rc3176502953@nixpkgs.nixlore.dev>
In-Reply-To: <513943.rc3173844239@nixpkgs.nixlore.dev>
References: <513943@nixpkgs.nixlore.dev> <513943.rc3173844239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513943#discussion_r3176502953
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
> @@ -156,23 +157,24 @@ stdenv.mkDerivation {
>      runHook postInstall
>    '';
>  
> -  nativeInstallCheckInputs = [
> -    versionCheckHook
> -  ];
> -  doInstallCheck = true;
> +  doCheck = true;

oops, found the fix. Everything should be working now
