From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autopush-rs: init at 1.81.3
Date: Tue, 19 May 2026 20:30:31 +0000
Message-ID: <520214.rc3269430023@nixpkgs.nixlore.dev>
In-Reply-To: <520214.patch.129bbf2f8ed5@nixpkgs.nixlore.dev>
References: <520214@nixpkgs.nixlore.dev> <520214.patch.129bbf2f8ed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520214#discussion_r3269430023
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autopush-rs/service-autoconnect.nix b/pkgs/by-name/au/autopush-rs/service-autoconnect.nix
> @@ -0,0 +1,100 @@
> [...]
> +let
> +  cfg = config.autoconnect;
> +  tomlFmt = pkgs.formats.toml { };
> +in
> +{
> +  _class = "service";
> +  options = {
> +    package = lib.mkOption {

Why not use mkPackageOption?
