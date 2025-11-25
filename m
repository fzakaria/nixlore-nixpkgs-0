From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librewolf 144.0.2-1: building locally
Date: Tue, 25 Nov 2025 21:27:24 +0000
Message-ID: <465052.c3577656467@nixpkgs.nixlore.dev>
In-Reply-To: <465052@nixpkgs.nixlore.dev>
References: <465052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465052#issuecomment-3577656467
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is building locally because the build failed in Hydra for nixos-unstable.
- [x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.librewolf-unwrapped.x86_64-linux): https://hydra.nixos.org/build/314587988
- [aarch64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.librewolf-unwrapped.aarch64-linux): https://hydra.nixos.org/build/314587973

This may be fixed by the Librewolf update in #464705? I'm not sure, I'm unfamiliar with the Firefox build system and thus cannot decipher the failure in the build logs.
