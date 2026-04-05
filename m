From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectre-meltdown-checker: 0.46-unstable-2024-08-04 -> 26.21.0401891
Date: Sun, 05 Apr 2026 14:17:25 +0000
Message-ID: <506169.c4188957837@nixpkgs.nixlore.dev>
In-Reply-To: <506169@nixpkgs.nixlore.dev>
References: <506169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506169#issuecomment-4188957837
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't hardware.cpu.amd.updateMicrocode suffice?

I already have it enabled, apparently linux-firmware usually contains outdated AMD microcode, and ucodenix uses a repository which provides latest versions extracted from various bioses.
https://github.com/e-tho/ucodenix#why-would-i-need-this-if-amd-already-provides-microcodes-for-linux
Or maybe this version of spectre-meltdown-checker has just broken detection for those few vulns that got detected on my pc, lol. I will try to verify later today if ucodenix fixes that.
