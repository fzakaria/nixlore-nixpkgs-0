From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hddfancontrol: add package option
Date: Sat, 27 Sep 2025 16:58:22 +0000
Message-ID: <446705.rc2384246792@nixpkgs.nixlore.dev>
In-Reply-To: <446705.patch.6320c5357457@nixpkgs.nixlore.dev>
References: <446705@nixpkgs.nixlore.dev> <446705.patch.6320c5357457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446705#discussion_r2384246792
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/hddfancontrol.nix b/nixos/modules/services/hardware/hddfancontrol.nix
> @@ -42,6 +42,7 @@ in
>  
>    options = {
>      services.hddfancontrol.enable = lib.mkEnableOption "hddfancontrol daemon";
> +    services.hddfancontrol.package = lib.mkPackageOption pkgs [ "hddfancontrol" ] { };

dont think "hddfancontrol" should be in a list here?
