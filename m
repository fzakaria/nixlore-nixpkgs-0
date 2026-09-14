From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_23: 23.1.0 -> 23.1.2
Date: Mon, 14 Sep 2026 00:52:33 +0000
Message-ID: <563016.c5657539212@nixpkgs.nixlore.dev>
In-Reply-To: <563016@nixpkgs.nixlore.dev>
References: <563016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563016#issuecomment-5657539212
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i forgot, `compiler-rt-no-libc` is also already broken on aarch64-linux. see https://hydra.nixos.org/build/345298051. should be fixed, but not a regression. i think that's where all of the failures i didn't call out in the description came from.
