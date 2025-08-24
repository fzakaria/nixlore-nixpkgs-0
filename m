From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTests.podman: quadlet test is broken
Date: Sun, 24 Aug 2025 13:26:35 +0000
Message-ID: <436472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436472
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The quadlet test is not able to find the sleep binary and retries infinitely instead of sleeping.
See https://hydra.nixos.org/build/305558012/log 

I couldn't figure out how to fix this.

@NixOS/podman

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436472
