From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: init
Date: Fri, 31 Jul 2026 09:08:47 +0000
Message-ID: <540530.rc3689328100@nixpkgs.nixlore.dev>
In-Reply-To: <540530.rc3669381457@nixpkgs.nixlore.dev>
References: <540530@nixpkgs.nixlore.dev> <540530.rc3669381457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540530#discussion_r3689328100
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/noctalia-greeter.nix b/nixos/modules/services/display-managers/noctalia-greeter.nix
> @@ -0,0 +1,123 @@
> [...]
> +    listOf
> +    nullOr
> +    str
> +    ;
> +in
> +{
> +  options.programs.noctalia-greeter = {
> +    enable = mkEnableOption "Noctalia Greeter, Minimal login greeter for greetd";

Hm, not sure, since `pkgs` says that descriptions shouldn't start with the indefinite article, so maybe we should do that here too?
