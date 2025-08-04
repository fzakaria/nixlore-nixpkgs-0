From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Mon, 04 Aug 2025 15:04:54 +0000
Message-ID: <428972.c3151161713@nixpkgs.nixlore.dev>
In-Reply-To: <428972@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#issuecomment-3151161713
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have any DM enabled, never had, intentionally. And after today's `nixos-unstable` bump, `getty@tty1` is not autostarting. I get a cool black screen instead, at least the service is there for me to manually start. Is this intentional?

PS: I don't touch any option related to autovt or display-manager, but I do change `services.getty.{loginProgram,loginOptions,extraArgs}`.
