From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: init
Date: Tue, 28 Jul 2026 20:35:18 +0000
Message-ID: <540530.rc3668990572@nixpkgs.nixlore.dev>
In-Reply-To: <540530.rc3641064920@nixpkgs.nixlore.dev>
References: <540530@nixpkgs.nixlore.dev> <540530.rc3641064920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540530#discussion_r3668990572
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/noctalia-greeter.nix b/nixos/modules/programs/noctalia-greeter.nix
> @@ -0,0 +1,94 @@
> [...]
> +    ;
> +
> +  inherit (lib.types)
> +    str
> +    ;
> +in
> +{
> +  options.programs.noctalia-greeter = {

regreet recently got moved to displayManager too https://github.com/NixOS/nixpkgs/commit/510442ed2411bf91e05e3fb3b7b9f78a4f5f32be
