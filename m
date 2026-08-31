From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/opengist: init; opengist: add git to path
Date: Mon, 31 Aug 2026 18:40:32 +0000
Message-ID: <555141.rc3897307065@nixpkgs.nixlore.dev>
In-Reply-To: <555141.patch.cccd94beb82a@nixpkgs.nixlore.dev>
References: <555141@nixpkgs.nixlore.dev> <555141.patch.cccd94beb82a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555141#discussion_r3897307065
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/opengist.nix b/nixos/modules/services/web-apps/opengist.nix
> @@ -0,0 +1,400 @@
> [...]
> +    oneOf
> +    path
> +    str
> +    submodule
> +    ;
> +in
> +{
> +  options.services.opengist = {

In nixpkgs there is an experimental way to write modules, maybe you have come across them, called modular services. https://github.com/NixOS/nixpkgs/blob/master/nixos/README-modular-services.md
If you are interested we can turn this module into a modular service, which comes with a good UX for running multiple instances of the same service, among other things.

Let me know if you are interested in porting this to a modular service, or I am happy to adapt this PR while keeping your ownership and giving you the proper credit.

I will respect your decision if you think we should not pursue it for this module at all, so don't feel pressured into using them.
