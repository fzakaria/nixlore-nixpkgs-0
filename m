From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVMF (AAVMF): broken on nixos-unstable?
Date: Wed, 08 Apr 2026 19:21:46 +0000
Message-ID: <485220.c4208999174@nixpkgs.nixlore.dev>
In-Reply-To: <485220@nixpkgs.nixlore.dev>
References: <485220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485220#issuecomment-4208999174
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this is limited to darwin. I was able to start an incus VM on aarch64 (it uses OVMF) without issue. I also was under the impression our OVMF was used across the board with nixos tests, but even if not there are a few that do so explicitly.

I ran that repo on an rpi4, and it failed, but I'm not sure what to make out of that.

Sadly, virtualization is a bit of a shit show in aarch64 land.

> I also had issues with secureboot with hvf. I had to override OVMF and add a qemu argument. 

Is the problem secureboot? Did you try just disabling it in the VM, but using the stock OVMF?
