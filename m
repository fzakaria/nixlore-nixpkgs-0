From: "machitgarha" <machitgarha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add support for `pkgsCross.mingwW64.gtkmm4`
Date: Sun, 04 Jan 2026 16:18:21 +0000
Message-ID: <476888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476888
X-GitHub-Login: machitgarha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, shout-outs to everyone involving in Nix packages!

Recently, I wanted to cross-compile a Gtkmm(4) application for Windows using MinGW; however, it seems it's not supported on Nix. I tried setting `allowUnsupportedSystem` to true and to use overlays to fix the build procedure bit by bit, but at some point, I encountered an error which I couldn't fix.

So, I came across the conclusion that maybe fixing the package definitions (with the help of [MinGW packages repo](https://github.com/msys2/MINGW-packages/)) while getting help from the community might be a good idea. I'm willing to help with this, but I'm still a newcomer, though my Nix knowledge should be enough.

What's your thoughts on this? Is this something you (the Nix community) would look forward into?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476888
