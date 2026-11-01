From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Sun, 01 Nov 2026 00:42:23 +0000
Message-ID: <581583.c6551309991@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#issuecomment-6551309991
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 581583`
Commit: [`89d55244bc9e33fdd261cd8a0df4562a155c12d1`](https://github.com/NixOS/nixpkgs/commit/89d55244bc9e33fdd261cd8a0df4562a155c12d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/89d55244bc9e33fdd261cd8a0df4562a155c12d1..pull/581583/head))
Merge: [`9e87c431b3bd03d4fe6033acae4811451f205498`](https://github.com/NixOS/nixpkgs/commit/9e87c431b3bd03d4fe6033acae4811451f205498)

Triggered by @iedame (60272)
Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/41253763877/attempts/1

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 14 packages failed to build:

- acme-dns
- azurehound
- barrage
- chrony
- ciftilib
- cod
- dnsmonster
- hof
- mole
- pomodoro
- python313Packages.fastnlo-toolkit
- python313Packages.monosat
- python314Packages.fastnlo-toolkit
- python314Packages.monosat
:white_check_mark: 36 packages built:

- alcom
- bettercap
- bic
- bigloo
- coan
- conceal
- coturn
- dapl
- dapl-native
- docuseal
- element
- enigma
- evebox
- fastnlo-toolkit
- fjo
- flex-ndax
- flitter
- gapcast
- git-chain
- git-instafix
- gittyup
- grit
- gwyddion
- inav-blackbox-tools
- jp2a
- jsign
- kea
- klog-rs
- lc0
- libmpd
- livedl
- magika-cli
- monosat
- motion
- omorfi
- rsop
