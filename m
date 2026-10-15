From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] context-mode: 1.0.143 -> 1.0.169, install the opencode plugin entry
Date: Thu, 15 Oct 2026 21:00:48 +0000
Message-ID: <567569.rc4288231246@nixpkgs.nixlore.dev>
In-Reply-To: <567569.patch.e6453a99006e@nixpkgs.nixlore.dev>
References: <567569@nixpkgs.nixlore.dev> <567569.patch.e6453a99006e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567569#discussion_r4288231246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/context-mode/package.nix b/pkgs/by-name/co/context-mode/package.nix
> @@ -60,13 +114,23 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru = {
> +    zod = fetchurl {

Can fetchzip unpack this file?
