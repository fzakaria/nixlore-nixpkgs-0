From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Thu, 25 Jun 2026 14:36:25 +0000
Message-ID: <527621.rc3475236712@nixpkgs.nixlore.dev>
In-Reply-To: <527621.rc3473653745@nixpkgs.nixlore.dev>
References: <527621@nixpkgs.nixlore.dev> <527621.rc3473653745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527621#discussion_r3475236712
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-authentication-service.nix b/nixos/modules/services/matrix/matrix-authentication-service.nix
> @@ -0,0 +1,442 @@
> [...]
> +    if pruned ? upstream_oauth2 && pruned.upstream_oauth2 == { } then
> +      removeAttrs pruned [ "upstream_oauth2" ]
> +    else
> +      pruned;
> +  configFile = format.generate "config.yaml" finalSettings;
> +in
> +{
> +  meta.maintainers = with lib.maintainers; [

waiting for confirmation of everyone
