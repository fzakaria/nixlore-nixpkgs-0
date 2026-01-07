From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easytier.services.default: init
Date: Wed, 07 Jan 2026 19:34:41 +0000
Message-ID: <476861.rc2669825088@nixpkgs.nixlore.dev>
In-Reply-To: <476861.patch.86c915a38078@nixpkgs.nixlore.dev>
References: <476861@nixpkgs.nixlore.dev> <476861.patch.86c915a38078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476861#discussion_r2669825088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easytier/service.nix b/pkgs/by-name/ea/easytier/service.nix
> @@ -0,0 +1,196 @@
> [...]
> +{
> +  _class = "service";
> +
> +  meta.maintainers = with lib.maintainers; [ moraxyc ];
> +
> +  options = {
> +    easytier = {
> +      package = lib.mkOption {

Please use lib.mkPackageOption.
