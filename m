From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/coolercontrol: fix nvidia support
Date: Sat, 25 Oct 2025 21:14:05 +0000
Message-ID: <453147.r3380243768@nixpkgs.nixlore.dev>
In-Reply-To: <453147@nixpkgs.nixlore.dev>
References: <453147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453147#pullrequestreview-3380243768
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems like OfBorg is either stuck or busy doing other stuff. Sigh…

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 453147`
Commit: `d2c39d0a24fe6301b8d687d61838bb81acb151a6`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- coolercontrol.coolercontrold
- nixpkgs-manual

---

`coolercontrol.coolercontrold.passthru.tests` can't fine the version string, but that seems already borked on master. Must've missed that the `--version ` output changed at some point. Ah well…

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
