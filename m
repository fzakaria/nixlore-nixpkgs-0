From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] (Draft) NixOS vars
Date: Wed, 29 Jul 2026 18:51:07 +0000
Message-ID: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been working on a re-implementation of NixOS vars as part of the [Google Summer of Code](https://discourse.nixos.org/t/gsoc-contributors-2026-announced/77328) project, together with my mentor @Lassulus. For info about the API, check the README included with this PR.
 
## Things done

This PR implements a basic CLI for working with vars, a NixOS module that can be used together with the CLI, and some simple examples. There's also a simple NixOS test.

A bunch of concepts in the API have temporary names. Feel free to suggest better ones!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/547171
base-commit: 191e87d6a88658d67b3c5c5a22762ced3e7d65aa
