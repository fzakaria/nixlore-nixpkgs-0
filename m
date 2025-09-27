From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hddfancontrol: add package option
Date: Sat, 27 Sep 2025 17:06:00 +0000
Message-ID: <446705.rc2384248882@nixpkgs.nixlore.dev>
In-Reply-To: <446705.rc2384246792@nixpkgs.nixlore.dev>
References: <446705@nixpkgs.nixlore.dev> <446705.rc2384246792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446705#discussion_r2384248882
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/hddfancontrol.nix b/nixos/modules/services/hardware/hddfancontrol.nix
> @@ -42,6 +42,7 @@ in
>  
>    options = {
>      services.hddfancontrol.enable = lib.mkEnableOption "hddfancontrol daemon";
> +    services.hddfancontrol.package = lib.mkPackageOption pkgs [ "hddfancontrol" ] { };

No, it doesn't have to be. Thank you for catching that.
