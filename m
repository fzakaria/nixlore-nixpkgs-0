From: "liamthexpl0rer" <liamthexpl0rer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 03 Jun 2026 12:50:33 +0000
Message-ID: <446307.c4612480002@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4612480002
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You'll also want to disable the current modules from nixos stable
> 
> ```nix
> disabledModules = [ 
>   "services/security/crowdsec.nix"
>   "services/security/crowdsec-firewall-bouncer.nix"
>  ];
> 
> imports = [ 
>   "${inputs.nixpkgs-unstable}/nixos/modules/services/security/crowdsec.nix" 
>   "${inputs.nixpkgs-unstable}/nixos/modules/services/security/crowdsec-firewall-bouncer.nix" 
> ];
> ```

Thanks! I will test it out after merge (and hydra build). ;)
