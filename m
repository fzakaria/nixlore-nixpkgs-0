From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/opengist: init; opengist: add git to path
Date: Tue, 01 Sep 2026 16:02:20 +0000
Message-ID: <555141.rc3905970504@nixpkgs.nixlore.dev>
In-Reply-To: <555141.rc3897307065@nixpkgs.nixlore.dev>
References: <555141@nixpkgs.nixlore.dev> <555141.rc3897307065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555141#discussion_r3905970504
X-GitHub-Login: tomasriveral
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

I'm interested in trying to do this. I think it would be sure first than the modules is good and then change it to a modular service. I'm interested to learn and try how to write modular services. Do you know if there is more documentation that just this README?
