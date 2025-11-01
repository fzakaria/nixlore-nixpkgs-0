From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: relax disallowedRequisites to disallowedReferences to fix cuda build
Date: Sat, 01 Nov 2025 09:55:24 +0000
Message-ID: <457391.c3476106879@nixpkgs.nixlore.dev>
In-Reply-To: <457391@nixpkgs.nixlore.dev>
References: <457391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457391#issuecomment-3476106879
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457391 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `cd7510e4de167e9f788b41b378bcf5f131ba7cc4`

---
### `x86_64-linux`

  :white_check_mark: 21 packages built:

- dropbox
- dropbox-cli
- dropbox-cli.nautilusExtension
- eyewitness
- firefox
- firefox-beta
- firefox-bin
- firefox-devedition
- firefox-esr
- firefox-mobile
- floorp-bin
- librewolf
- librewolf-bin
- mate.caja-dropbox
- nixpkgs-manual
- sitespeed-io
- thunderbird (thunderbird-latest)
- thunderbird-140 (thunderbird-esr)
- thunderbird-bin
- thunderbird-esr-bin
- vimb
