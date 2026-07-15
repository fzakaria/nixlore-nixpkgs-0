From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu_test: Remove hostCpuOnly flag
Date: Wed, 15 Jul 2026 08:10:27 +0000
Message-ID: <541354.c4978312364@nixpkgs.nixlore.dev>
In-Reply-To: <541354@nixpkgs.nixlore.dev>
References: <541354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541354#issuecomment-4978312364
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure it isn't and my whole point is that I don't think it matters.
The Hydra queue-runner decides (similarily to the remote-build mechanism) where to schedule based on the systems a machine claims to have (well, and other things like system-features).
In the binfmt-case you just add `aarch64-linux` as additional system to your x86_64-linux.
