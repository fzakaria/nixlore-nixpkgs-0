From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.netbox-napalm-plugin: 0.3.3 -> 0.3.4
Date: Mon, 09 Feb 2026 21:24:36 +0000
Message-ID: <477678.c3873943338@nixpkgs.nixlore.dev>
In-Reply-To: <477678@nixpkgs.nixlore.dev>
References: <477678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477678#issuecomment-3873943338
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477678`
Commit: `524305b51c4963cf138272fdc77e4a7b452ac0be`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
```
┏━ 5 Errors:
┃ error: Cannot build '/nix/store/qg6igyq38qjxqnmr8bj3dw2x0z1crkwn-review-shel…
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/jblpwad1n6wg7jcprkgfwal7jj995hr4-review-shell
┃ error: Cannot build '/nix/store/2d3zg1naqjql1d9kdcpcz52agqcw52gm-python3.13-…
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/p9j4fb4nrw1b82dmd2vb3dywiv95v25m-python3.13-netbox-napal…
┃          /nix/store/s9a9l3m6v45d8nlz6dp4nsr03ymjcjqf-python3.13-netbox-napal…
┃ error: Cannot build '/nix/store/q3jcrdc6g3b7cfk23vj3hg2s82gld8v6-python3.13-…
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/0yzc5vbc87d1jzixfphndv07fj46hhx8-python3.13-napalm-5.0.0…
┃          /nix/store/4mn7ck83bxn8wz01qhg631r76ngwhqlc-python3.13-napalm-5.0.0
┃ error: Cannot build '/nix/store/4y9rrhjiv28wqhvqihijpdv4g31q49w1-python3.13-…
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/blgwiansd2gh7xkdaja5cfhspnzsrbv9-python3.13-netutils-1.1…
┃          /nix/store/drbpqa6crv7mhlfbzbaf082q5m3lnijm-python3.13-netutils-1.1…
┃ error: hash mismatch in fixed-output derivation '/nix/store/vw37vypik7xcs9qk…
┃          specified: sha256-j5SSlbxQtJvjZoloB9eS7moiISfFcVZZPg6OG+LpyBI=
┃             got:    sha256-mUP4QqRvHbULdQcI0rOWwMrp5t/meVdml0ZUAZrT2iY=
┣━ Dependency Graph:
┃          ┌─ ⚠ source failed with hash mismatch after ⏱ 1s
┃       ┌─ ⏸ python3.13-netutils-1.17.0
┃    ┌─ ⏸ python3.13-napalm-5.0.0
┃ ┌─ ⏸ python3.13-netbox-napalm-plugin-0.3.4
┃ ⏸ review-shell
┣━━━ Builds
┗━ ∑ ⏵ 0 │ ✔ 0 │ ⏸ 4 │ ⚠ Exited after 1 build failures at 00:24:27 after 5s
```
