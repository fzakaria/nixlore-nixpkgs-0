From: "lxp" <lxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/environment.memoryAllocator.provider: Building with scudo is broken
Date: Sat, 20 Sep 2025 17:52:07 +0000
Message-ID: <437368.c3315138603@nixpkgs.nixlore.dev>
In-Reply-To: <437368@nixpkgs.nixlore.dev>
References: <437368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437368#issuecomment-3315138603
X-GitHub-Login: lxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference: The MR to master was reverted due to causing a mass-rebuild (https://github.com/NixOS/nixpkgs/pull/444663).  The fix now goes via staging (https://github.com/NixOS/nixpkgs/pull/444670).
