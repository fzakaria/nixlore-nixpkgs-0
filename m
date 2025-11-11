From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add services.nextcloud.imaginary.enable option
Date: Tue, 11 Nov 2025 21:36:09 +0000
Message-ID: <460300.rc2515907551@nixpkgs.nixlore.dev>
In-Reply-To: <460300.rc2515877561@nixpkgs.nixlore.dev>
References: <460300@nixpkgs.nixlore.dev> <460300.rc2515877561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460300#discussion_r2515907551
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-imaginary.nix b/nixos/modules/services/web-apps/nextcloud-imaginary.nix
> @@ -0,0 +1,35 @@
> [...]
> +{
> +  options.services.nextcloud.imaginary = {
> +    enable = lib.mkEnableOption "Imaginary";
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services = {
> +      imaginary = {

I don't really care, I just did it this way because notify_push also has it's own module. I'll inline it now :+1:
