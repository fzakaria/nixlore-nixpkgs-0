From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easytier.services.default: init
Date: Wed, 07 Jan 2026 20:05:04 +0000
Message-ID: <476861.rc2669915088@nixpkgs.nixlore.dev>
In-Reply-To: <476861.rc2669825248@nixpkgs.nixlore.dev>
References: <476861@nixpkgs.nixlore.dev> <476861.rc2669825248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476861#discussion_r2669915088
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easytier/service.nix b/pkgs/by-name/ea/easytier/service.nix
> @@ -0,0 +1,196 @@
> [...]
> +in
> +{
> +  _class = "service";
> +
> +  meta.maintainers = with lib.maintainers; [ moraxyc ];
> +
> +  options = {
> +    easytier = {

Since a modular service is designed to be importable, an additional enable option is no need.
