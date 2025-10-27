From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Somehow stop introducing impurities when `boot.binfmt.emulatedSystems` is used
Date: Mon, 27 Oct 2025 13:10:22 +0000
Message-ID: <456200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456200
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[At the moment, the description for the `boot.binfmt.emulatedSystems` NixOS option says:](https://github.com/NixOS/nixpkgs/blob/660cd4ab706327664fdfc983f1c543bb7e520ee4/nixos/modules/system/boot/binfmt.nix#L315)

> Warning: the builder can execute all emulated systems within the same build, which introduces impurities in the case of cross compilation.

It would be nice if the builder could be made to somehow not be able to execute code for  all emulated systems within the same build so that we can get rid of those impurities and get rid of that warning.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456200
