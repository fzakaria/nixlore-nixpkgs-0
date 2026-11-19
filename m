From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Expensive NixOS tests (evaluation)
Date: Thu, 19 Nov 2026 11:03:25 +0000
Message-ID: <590370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590370
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating hydra on hydra.nixos.org,

We identified some tests that require more memory than others and might be worth looking into:

- nixos.tests.openssh
- nixos.tests.acme.http01-builtin


For openssh I saw it would instantiate an larger amount of nodes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590370
