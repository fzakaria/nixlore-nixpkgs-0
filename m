From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: mark as broken haskellPackages last successful Hydra build from 2015 to 2024
Date: Mon, 10 Nov 2025 13:55:06 +0000
Message-ID: <459465.c3511797797@nixpkgs.nixlore.dev>
In-Reply-To: <459465@nixpkgs.nixlore.dev>
References: <459465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459465#issuecomment-3511797797
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I intended to include in this PR all haskellPackages that needs to be marked as broken or unsupported but as per https://github.com/NixOS/nixpkgs/pull/460343 I am stepping down as maintainer. Anyone wants to take over? I'm sorry for the trouble, I also have the following list with packages that don't have a last successful build date (needs a double check and to filter unsupported from broken ones):
```
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.AppleScript.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.AppleScript.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.AvlTree.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.AvlTree.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.clod.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.clod.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.exinst-base.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.exinst-base.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.fudgets.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.fudgets.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.genvalidity-dirforest.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.genvalidity-dirforest.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.gi-gdkx113.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.gi-gdkx113.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.gi-gdkx114.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.gi-gdkx114.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.gi-gtkosxapplication.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.gi-gtkosxapplication.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.gi-soup3.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.gi-soup3.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.gtk-mac-integration.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.gtk-mac-integration.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.gtk3-mac-integration.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.gtk3-mac-integration.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.heftia-effects.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.heftia-effects.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.highlight.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.highlight.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.hunspell-hs.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.hunspell-hs.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.inline-asm.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.inline-asm.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.inline-r.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.inline-r.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.langchain-hs.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.langchain-hs.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.llvm-tf.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.llvm-tf.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.murder.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.murder.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.network-can.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.network-can.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.ollama-holes-plugin.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.ollama-holes-plugin.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.om-time.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.om-time.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.ping-wrapper.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.ping-wrapper.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.posix-socket.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.posix-socket.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.posix-timer.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.posix-timer.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.sasha.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.sasha.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.select.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.select.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.sha256.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.sha256.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.SyntaxMacros.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.SyntaxMacros.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.tailfile-hinotify.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.tailfile-hinotify.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.trexio-hs.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.trexio-hs.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.typed-gui.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.typed-gui.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.winio.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.winio.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.xls.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.xls.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.xmonad-utils.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.xmonad-utils.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.zot.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.zot.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.zxcvbn-c.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.zxcvbn-c.aarch64-darwin

```
