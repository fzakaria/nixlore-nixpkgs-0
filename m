From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.35.0 -> 1.35.1
Date: Wed, 31 Dec 2025 14:12:10 +0000
Message-ID: <475548.rc2655458844@nixpkgs.nixlore.dev>
In-Reply-To: <475548.patch.cb3a910f418b@nixpkgs.nixlore.dev>
References: <475548@nixpkgs.nixlore.dev> <475548.patch.cb3a910f418b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475548#discussion_r2655458844
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vaultwarden/webvault.nix b/pkgs/by-name/va/vaultwarden/webvault.nix
> @@ -11,7 +11,7 @@
>  
>  buildNpmPackage rec {
>    pname = "vaultwarden-webvault";
> -  version = "2025.12.0.0";
> +  version = "2025.12.1.0";
>  
>    # doesn't build with newer versions
>    nodejs = nodejs_22;

Does this update or the last update allow a newer node version?
