From: "liamthexpl0rer" <liamthexpl0rer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Tue, 13 Oct 2026 12:51:17 +0000
Message-ID: <535319.c6145954559@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#issuecomment-6145954559
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If I use the newest commit the rebuild fails.
> 
> This has something to do with how you use this PR. `nixos/modules/services/security/crowdsec.nix` _should_ not exist in this PR, it was replaced by `nixos/modules/services/security/crowdsec/default.nix`.

Thanks for the info! I will edit my imports and check if crowdsec will throw the error logs again. ^^
