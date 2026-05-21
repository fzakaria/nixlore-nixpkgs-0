From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evince: 48.1 -> 48.4
Date: Thu, 21 May 2026 23:16:14 +0000
Message-ID: <522829.c4513521463@nixpkgs.nixlore.dev>
In-Reply-To: <522829@nixpkgs.nixlore.dev>
References: <522829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522829#issuecomment-4513521463
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `hqplayer-desktop` build failure is a `.deb` source 404ing

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522829`
Commit: [`436577778a7e429aa7af4f6809fa65867616bf34`](https://github.com/NixOS/nixpkgs/commit/436577778a7e429aa7af4f6809fa65867616bf34) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/436577778a7e429aa7af4f6809fa65867616bf34..pull/522829/head))
Merge: [`3882ac2a611b35e25fffd672c54adc94660ec139`](https://github.com/NixOS/nixpkgs/commit/3882ac2a611b35e25fffd672c54adc94660ec139)

Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/26258298390

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- hqplayer-desktop
- hqplayer-desktop.doc

  :white_check_mark: 7 packages built:

- denemo
- evince
- evince.dev
- evince.devdoc
- phosh
- phosh-mobile-settings
- sushi

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- hqplayer-desktop
- hqplayer-desktop.doc

  :white_check_mark: 7 packages built:

- denemo
- evince
- evince.dev
- evince.devdoc
- phosh
- phosh-mobile-settings
- sushi

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
