From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: eval channel blockers in ci
Date: Wed, 24 Jun 2026 08:15:05 +0000
Message-ID: <534852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534852
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently are not check if all channel blockers would still eval, if we could test this we could catch easly avoidable mistakes like:

- #516986
- #517762

And would hopefully lead to less channel blockers getting merged into master, for that we probly would need to eval the following 3 channel blocker lists:

- nixpkgs-unstable: https://github.com/NixOS/nixpkgs/blob/77c42f7bf2a56ca7a183dc8af19468d55c500c20/pkgs/top-level/release.nix#L211
- nixpkgs-stable versions: https://github.com/NixOS/nixpkgs/blob/77c42f7bf2a56ca7a183dc8af19468d55c500c20/pkgs/top-level/release.nix#L114
- nixos: https://github.com/NixOS/nixpkgs/blob/77c42f7bf2a56ca7a183dc8af19468d55c500c20/nixos/release-combined.nix#L54

cc: @NixOS/nixpkgs-ci

---
GitHub: https://github.com/NixOS/nixpkgs/issues/534852
