From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchPnpmDeps: fix changed hashes due to sqlite bump by reverting to old format
Date: Tue, 07 Jul 2026 12:51:53 +0000
Message-ID: <538919.c4903988080@nixpkgs.nixlore.dev>
In-Reply-To: <538919@nixpkgs.nixlore.dev>
References: <538919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538919#issuecomment-4903988080
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about your `gitbutler` failure, maybe a flaky test?

Works for me now on a different machine:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538919`
Commit: `0bcf0134e14c2907e8aa303506f7c123d558a26a`

---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- ansible-language-server
- authelia
- chiri
- element-desktop
- element-web (element-web-unwrapped)
- folo
- gitbutler
- home-assistant-custom-lovelace-modules.atomic-calendar-revive
- murmure
- siyuan
- sparkle
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v4
- woodpecker-server
