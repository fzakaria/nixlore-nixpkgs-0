From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrcvideocacher: 2026.4.4 -> 2026.4.6
Date: Sun, 26 Apr 2026 01:49:51 +0000
Message-ID: <511700.c4321025773@nixpkgs.nixlore.dev>
In-Reply-To: <511700@nixpkgs.nixlore.dev>
References: <511700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511700#issuecomment-4321025773
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the autoupdate script works as intended, `@r-ryantm` will automatically create a PR for it a few minutes to hours after a new release. This PR you can merge with the comment but AFAIK manual PRs need to be reviewed.

`r-ryantm` loops through all packages to check for updates. At the moment it takes about 9 days per loop.

> Let's see if `@ofborg` works now.

Ofborg doesn't build unfree packages. Fortunately I can! :)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511700`
Commit: `3e46b466fb4a5b21d3a19ed7c3159a086c3e8816`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vrcvideocacher
