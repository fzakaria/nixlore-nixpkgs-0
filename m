From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wannier90: relax numerical thresholds
Date: Fri, 23 Jan 2026 09:45:12 +0000
Message-ID: <481917.c3789360104@nixpkgs.nixlore.dev>
In-Reply-To: <481917@nixpkgs.nixlore.dev>
References: <481917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481917#issuecomment-3789360104
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, but why are they failing specifically in NixOS-QChem? There is not a single failure on hydra.nixos.org and as far as I remember, some of them also run AMD CPUs (as does my workstation, where it also doesn't fail).

We override stdenv with some more optimization flags. That may also have something to do with it.
