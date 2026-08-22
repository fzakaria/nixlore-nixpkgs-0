From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: expose driver libraries to NVENC probe
Date: Sat, 22 Aug 2026 21:28:26 +0000
Message-ID: <551599.c5382691244@nixpkgs.nixlore.dev>
In-Reply-To: <551599@nixpkgs.nixlore.dev>
References: <551599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551599#issuecomment-5382691244
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no, set `nixpkgs.config.cudaSupport = true` in your flake, and enjoy. https://wiki.nixos.org/wiki/CUDA#Enabling_CUDA_In_Packages

If you need cache, use the cuda cache: https://wiki.nixos.org/wiki/CUDA#NixOS
