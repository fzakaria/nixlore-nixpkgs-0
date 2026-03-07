From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: add dc_580 and dc_590 drivers
Date: Sat, 07 Mar 2026 11:41:52 +0000
Message-ID: <496834.rc2899567205@nixpkgs.nixlore.dev>
In-Reply-To: <496834.patch.680f6c90b143@nixpkgs.nixlore.dev>
References: <496834@nixpkgs.nixlore.dev> <496834.patch.680f6c90b143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496834#discussion_r2899567205
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -136,6 +147,17 @@ rec {
>      useFabricmanager = true;
>    };
>  
> +  dc_legacy_535 = generic rec {

This release will be EOL in June, is there a specific reason to keep it?
