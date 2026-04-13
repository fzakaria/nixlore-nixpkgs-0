From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultwarden.webvault: 2026.1.1+0 -> 2026.2.0+0
Date: Mon, 13 Apr 2026 11:58:49 +0000
Message-ID: <509539.rc3072813882@nixpkgs.nixlore.dev>
In-Reply-To: <509539.patch.ecc662dc4f17@nixpkgs.nixlore.dev>
References: <509539@nixpkgs.nixlore.dev> <509539.patch.ecc662dc4f17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509539#discussion_r3072813882
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vaultwarden/webvault.nix b/pkgs/by-name/va/vaultwarden/webvault.nix
> @@ -68,8 +64,7 @@ buildNpmPackage rec {
>  
>    meta = {
>      description = "Integrates the web vault into vaultwarden";
> -    homepage = "https://github.com/dani-garcia/bw_web_builds";
> -    changelog = "https://github.com/dani-garcia/bw_web_builds/releases/tag/v${lib.concatStringsSep "." (lib.take 3 (lib.versions.splitVersion version))}";

They no longer do release notes or a changelog
