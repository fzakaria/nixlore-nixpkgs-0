From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Thu, 23 Jul 2026 13:46:50 +0000
Message-ID: <498040.c5059157262@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-5059157262
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah `pkgs/development/python-modules/flashinfer/default.nix` now needs `requests` added to `dependencies = [ ... ]`. This was genuinely missing before already, but previously `torch` was covering `requests` until its derivation got cleaned up. Seems like this went unnoticed since flashinfer is only ever used in CUDA paths.
> 
> Similarly, `pkgs/development/python-modules/outlines/default.nix` needs `pillow` in its dependencies.

Yes, this was revealed by https://github.com/NixOS/nixpkgs/pull/536976.
