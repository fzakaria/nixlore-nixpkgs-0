From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Tue, 18 Aug 2026 15:26:42 +0000
Message-ID: <547171.rc3805505806@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3785432657@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3785432657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3805505806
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

Hmm, the idea was that prompts could be shared. You're right that this is maybe not super common in practice. I'll ask everyone else what they think in tomorrow's meeting, and make the change you suggested if people are OK with it!
