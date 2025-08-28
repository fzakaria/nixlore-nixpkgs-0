From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild: `--no-build-output` flag does not work
Date: Thu, 28 Aug 2025 10:28:57 +0000
Message-ID: <437872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437872
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`nixos-rebuild build --no-build-output` generates a ./result

## Steps To Reproduce

Run:

> nixos-rebuild build --no-build-output

Check if ./result was created locally.

## Expected behavior

`nixos-rebuild build --no-build-output` should not generate a ./result

---
GitHub: https://github.com/NixOS/nixpkgs/issues/437872
