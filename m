From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Fri, 21 Aug 2026 13:51:11 +0000
Message-ID: <547171.rc3830744078@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3785432657@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3785432657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3830744078
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-secrets/basic-generators/config/config2.nix b/nixos/tests/nixos-secrets/basic-generators/config/config2.nix
> @@ -0,0 +1,41 @@
> [...]
> +    "${modulesPath}/security/vars.nix"
> +  ];
> +
> +  vars = {
> +    prompts.example.description = "Your name";
> +
> +    generators.example = {
> +      prompts = [ "example" ];

I have since implemented this (the docs have not been updated yet though).
