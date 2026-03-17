From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: Add environmentFiles option
Date: Tue, 17 Mar 2026 15:23:10 +0000
Message-ID: <500670.c4075821613@nixpkgs.nixlore.dev>
In-Reply-To: <500670@nixpkgs.nixlore.dev>
References: <500670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500670#issuecomment-4075821613
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just use LoadCredential.
https://github.com/Kranzes/nix-config/blob/07be156bbd6351b1b9344041025782277ea63756/hosts/hetzner/hosted/grafana.nix#L21

Also lines 56-59
