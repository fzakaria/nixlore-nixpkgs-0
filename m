From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: migrate nixosTests to systemd-nspawn where appropriate
Date: Tue, 25 Aug 2026 19:15:22 +0000
Message-ID: <555640.c5415451568@nixpkgs.nixlore.dev>
In-Reply-To: <555640@nixpkgs.nixlore.dev>
References: <555640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555640#issuecomment-5415451568
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this nspawn should be more drop-in, and one can just nix-build -A nixosTests.alloy.qemu or nix-build -A nixosTests.alloy.nspawn, or we would have smarter scheduling for hydra/ofborg.

I mentioned to Ilan, but maybe worth posting here too: IMO it would make perfect sense, for instance, to schedule an nspawn-variant of NixOS tests before scheduling the same tests as VMs. It's more total compute, but the time-to-first-feedback is shorter.
