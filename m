From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/firefox: expose finalPackage
Date: Wed, 26 Nov 2025 09:09:13 +0000
Message-ID: <465191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465191
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to access the `firefox` derivation in my NixOS config but `config.programs.firefox.package` returns the non-overridden Firefox package which doesn't include the config options from the module applied.

A bunch of other modules work around this by exposing a read only `finalPackage` option and I'm requesting that to be added for the `firefox` module as well.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/465191
