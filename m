From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.hipblaslt
Date: Mon, 20 Oct 2025 20:30:43 +0000
Message-ID: <449880.c3423622086@nixpkgs.nixlore.dev>
In-Reply-To: <449880@nixpkgs.nixlore.dev>
References: <449880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449880#issuecomment-3423622086
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just trying to understand how builds and cache work: Where do I find the Hydra build that produced the output you downloaded?  My reading of https://hydra.nixos.org/search?query=aotriton (and browsing into https://hydra.nixos.org/job/nixpkgs/trunk/rocmPackages.aotriton.x86_64-linux and https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.rocmPackages.aotriton.x86_64-linux) is that neither `nixpkgs:trunk` (`nixpkgs`) nor `nixos:trunk-combined` (`nixos-unstable`) had a successful build of aotriton since 2025-10-07.
