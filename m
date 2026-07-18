From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Godot 4.7: Forward+ and Mobile Renderer not working with nvidia GPU
Date: Sat, 18 Jul 2026 14:17:58 +0000
Message-ID: <542797.c5011587156@nixpkgs.nixlore.dev>
In-Reply-To: <542797@nixpkgs.nixlore.dev>
References: <542797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542797#issuecomment-5011587156
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to replicate this locally with `nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/d407951.tar.gz -p godot_4_7` but it worked for me on a 4090

Would be helpful if you could answer these:
- What driver version are you running (from `nvidia-smi`) and what drivers do you have in your `hardware.nvidia` config?
- Does `nix-shell -p vulkan-tools --run vkcube` work? To check if it's a vulkan issue or a godot-specific issue
