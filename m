From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] traccar: 6.15.2 -> 6.15.3
Date: Wed, 01 Jul 2026 09:30:52 +0000
Message-ID: <516776.rc3504765815@nixpkgs.nixlore.dev>
In-Reply-To: <516776.patch.5a8fac718920@nixpkgs.nixlore.dev>
References: <516776@nixpkgs.nixlore.dev> <516776.patch.5a8fac718920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516776#discussion_r3504765815
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/traccar/package.nix b/pkgs/by-name/tr/traccar/package.nix
> @@ -1,43 +1,100 @@
> [...]
>    '';
>  
>    meta = {
>      description = "Open source GPS tracking system";
>      homepage = "https://www.traccar.org/";
> -    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
> +    sourceProvenance = with lib.sourceTypes; [
> +      binaryBytecode

Is it still binaryBytecode?
