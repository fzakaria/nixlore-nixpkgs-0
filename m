From: "ekhh" <ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad: fix auto_connect failures
Date: Sun, 20 Sep 2026 19:36:33 +0000
Message-ID: <564824.rc4057874305@nixpkgs.nixlore.dev>
In-Reply-To: <564824.rc4056818540@nixpkgs.nixlore.dev>
References: <564824@nixpkgs.nixlore.dev> <564824.rc4056818540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564824#discussion_r4057874305
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mullvad/package.nix b/pkgs/by-name/mu/mullvad/package.nix
> @@ -15,7 +15,7 @@
>    versionCheckHook,
>  }:
>  
> -rustPlatform.buildRustPackage (finalAttrs: {
> +rustPlatform.buildRustPackage (finalAttrs: rec {

Removed `rec`.
