From: "Squawkykaka" <Squawkykaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: What is the correct thing to do when multiple executables for `cli` and `gui` versions of an app?
Date: Fri, 17 Oct 2025 05:51:37 +0000
Message-ID: <452831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452831
X-GitHub-Login: Squawkykaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am making a derivation for `nitrolaunch` and the program is split up into a `nitro_cli` and `nitro_gui` crate.
What is the correct way to package this application in nixpkgs?
Some options ive seen in nixpkgs:
- Symlinkjoin two derivations
- Have a `package-cli` and `package-gui` packages and the user can choose

What is the correct way in nixpkgs for this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/452831
