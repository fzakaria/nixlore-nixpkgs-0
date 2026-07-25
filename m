From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (how) Should we remove Monotone?
Date: Sat, 25 Jul 2026 13:30:05 +0000
Message-ID: <545607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545607
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've [packaged Monotone](https://search.nixos.org/packages?channel=unstable&query=monotone) and it's a dead CVS package with no upstream activity for ~21~ 12 years! So normally it easily fits the criteria and I'd just send an PR to drop it from nixpkgs. (I initially stumbled upon this as part of removing pcre https://github.com/NixOS/nixpkgs/issues/356387)

But there's also a [fetcher](https://github.com/NixOS/nixpkgs/tree/master/pkgs/build-support/fetchmtn), so I'm wondering if I can just drop it, or if we need to do anything special? There's nothing that internally makes use of the fetcher, so it's an easy removal in that regard.

Any advice?

cc @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545607
