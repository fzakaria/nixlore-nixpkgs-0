From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Tue, 03 Mar 2026 15:10:39 +0000
Message-ID: <478109.rc2878837698@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2779538220@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2779538220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2878837698
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
> @@ -261,6 +280,7 @@ in
>    };
>  
>    config = {
> +    _module.args.allMachines = config.allMachines;

I misunderstood how the testing modules were being evaluated. Using the `allMachines` from `config` now.

Thank you for your patience ^^
