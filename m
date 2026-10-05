From: "parthy" <parthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virtualbox: 7.2.18 -> 7.2.20
Date: Mon, 05 Oct 2026 09:19:50 +0000
Message-ID: <570438.rc4182446026@nixpkgs.nixlore.dev>
In-Reply-To: <570438.patch.50c1547a5c87@nixpkgs.nixlore.dev>
References: <570438@nixpkgs.nixlore.dev> <570438.patch.50c1547a5c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570438#discussion_r4182446026
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -72,9 +72,9 @@ let
> [...]
> -  virtualboxVersion = "7.2.18";
> +  virtualboxVersion = "7.2.20";
>    virtualboxSubVersion = "";
> -  virtualboxSha256 = "06db4060caadc70346335c0a731ca6667cdabf206de289c64f3f96f2d341b9d0";
> +  virtualboxSha256 = "5c2138213b72f36c129b92c2c267f2a40e9c98513f4c86a584327f09f9be706d";
>  
>    kvmPatchVboxVersion = "7.2.6";
>    kvmPatchVersion = "20260201";

This could also be updated to the latest release: https://github.com/cyberus-technology/virtualbox-kvm/releases/tag/dev-20260930
