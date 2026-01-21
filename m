From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.35.1 -> 1.35.2
Date: Wed, 21 Jan 2026 20:06:37 +0000
Message-ID: <478626.c3780913461@nixpkgs.nixlore.dev>
In-Reply-To: <478626@nixpkgs.nixlore.dev>
References: <478626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478626#issuecomment-3780913461
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not reproducible on Hydra https://hydra.nixos.org/job/nixos/unstable/nixpkgs.vaultwarden.x86_64-linux
> 
> From that report alone, I am not sure where the error could be.

I'm using the module which somehow pulls in the webvault package https://github.com/NixOS/nixpkgs/blob/bdaa7461f780469e311ba4cca9586725aaadb999/nixos/modules/services/security/vaultwarden/default.nix#L205 which causes the error. Hydra doesn't test for that...
