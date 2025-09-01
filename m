From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quake-injector: 06 -> 07
Date: Mon, 01 Sep 2025 16:01:04 +0000
Message-ID: <439207.rc2314285784@nixpkgs.nixlore.dev>
In-Reply-To: <439207.patch.e7e0c8dd7b47@nixpkgs.nixlore.dev>
References: <439207@nixpkgs.nixlore.dev> <439207.patch.e7e0c8dd7b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439207#discussion_r2314285784
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quake-injector/package.nix b/pkgs/by-name/qu/quake-injector/package.nix
> @@ -71,9 +80,5 @@ stdenv.mkDerivation (finalAttrs: {
>      maintainers = with lib.maintainers; [ theobori ];
>      mainProgram = "quake-injector";
>      platforms = jdk.meta.platforms;
> -    sourceProvenance = with lib.sourceTypes; [

Probably becomes just `sourceProvenance = [ lib.sourceTypes.binaryBytecode ];`
