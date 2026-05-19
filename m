From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ant: build from source
Date: Tue, 19 May 2026 07:10:40 +0000
Message-ID: <521111.rc3264339202@nixpkgs.nixlore.dev>
In-Reply-To: <521111.rc3264333663@nixpkgs.nixlore.dev>
References: <521111@nixpkgs.nixlore.dev> <521111.rc3264333663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521111#discussion_r3264339202
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ant/package.nix b/pkgs/by-name/an/ant/package.nix
> @@ -113,7 +127,9 @@ stdenv.mkDerivation (finalAttrs: {
>        by an object that implements a particular Task interface.
>      '';
>  
> -    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
> +    sourceProvenance = with lib.sourceTypes; [

Since Ant 1.7.0, Ant has a *hard*  dependency on JUnit https://ant.apache.org/manual/install.html#buildingant
