From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shogihome: fix darwin sandboxed build
Date: Fri, 20 Nov 2026 13:12:11 +0000
Message-ID: <590812.r5993163684@nixpkgs.nixlore.dev>
In-Reply-To: <590812@nixpkgs.nixlore.dev>
References: <590812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590812#pullrequestreview-5993163684
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you for this PR!

Since https://hydra.nixos.org/log/gw10dcld90lifp8szmmivkyvkddzciww-shogihome-1.29.1.drv is empty and I don't have an `aarch64-darwin` machine, it is hard for me to review.
Did Hydra change its Darwin sandbox setup recently?
Anyway, previously this package only built with [`sandbox=false`](https://github.com/NixOS/nixpkgs/pull/590761#pullrequestreview-5989790586), and with this change, it now passes even with `sandbox=true`. It is a good improvement.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590812`
Commit: `72de5e328f0b812b3be591184c34c88b3dd70d61`

---
### `aarch64-darwin` (sandbox=true)

  ✅ 1 package built:

- shogihome

---
### `aarch64-darwin` (sandbox=false)

  ✅ 1 package built:

- shogihome

---

[Built in this run](https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/44737638546) (nixpkgs-review 4.0.0)

Reviewed-by: kachick <kachick@users.noreply.github.com>
