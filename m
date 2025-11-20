From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cache Miss: Heavy packages (pytorch, triton, ffmpeg-full, even nix) require local build on nixos-unstable
Date: Thu, 20 Nov 2025 20:58:04 +0000
Message-ID: <463545.c3560016716@nixpkgs.nixlore.dev>
In-Reply-To: <463545@nixpkgs.nixlore.dev>
References: <463545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463545#issuecomment-3560016716
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.nix.x86_64-linux
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.ffmpeg-full.x86_64-linux
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python313Packages.torch.x86_64-linux
etc.

Swap will not help you here. Reduce the jobs/cores if you must, but it sounds like you have some kind of overlay. Share your config if you're stuck, though this is more appropriate as a question on discourse.nixos.org.
