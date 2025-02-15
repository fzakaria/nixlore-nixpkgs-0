From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Sat, 15 Feb 2025 17:35:40 +0000
Message-ID: <341215.c2661017887@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#issuecomment-2661017887
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it became too painful to maintain this patchset as a part of nixos, I decided to split it into different git repo for now.
https://github.com/CertainLach/nixos-qubes

This repo follows the same naming as NixOS, so patches from it should be also appliable to NixOS, but for quicker iteration it exposes itself as an overlay+flake.
It doesn't work right now, after I updated all the qubes packages to their latest versions (namely, Xen fails to build), but now it would be easier to fix than doing this inside of nixpkgs tree. It also has some missing parts, but right now my priority is to integrate those patches directly into NixOS, starting with https://github.com/NixOS/nixpkgs/pull/345127 required for usbguard changes.

After all the mandatory functionality will become useable for normal user without too much tinkering (ideally, enabling qubes option should be enough) - all patches from this repo will be applied to NixOS in a new pull request.
