From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: retain gcroots while qemu is running
Date: Tue, 06 Oct 2026 16:27:57 +0000
Message-ID: <440579.c6020727550@nixpkgs.nixlore.dev>
In-Reply-To: <440579@nixpkgs.nixlore.dev>
References: <440579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440579#issuecomment-6020727550
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, nice ;-)

On a first glance this looks like it's some magic env-var Nix eats. Of course, this doesn't make much sense since that's not in the environment where the GC is running, but that confused me for a moment upon review. What I'm trying to say is, this is sufficiently non-obvious that I'd request a short sentence about the why in the code.
