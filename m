From: "gorillamoe" <gorillamoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package description incomplete for kulala-core
Date: Sat, 27 Jun 2026 12:02:13 +0000
Message-ID: <536011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536011
X-GitHub-Login: gorillamoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just recently stumbled upon: https://github.com/NixOS/nixpkgs/blob/8c91a71d13451abc40eb9dae8910f972f979852f/pkgs%2Fby-name%2Fku%2Fkulala-core%2Fpackage.nix

it reads:

> Core parser and runner for kulala.nvim.

Which is true, but it also powers all other kulala tools now.

So, if you have support for any of those:

- Kulala Desktop
- Kulala for (Visual Studio) Code
- Kulala FMT (the formatter and converter)
- Kulala CLI (the standalone CLI, that also has image rendering support)
- and of course the Kulala for Neovim plugin 
- The zed extension is not yet updated, but its maintainer wrote today, that he's going to start to migrate to core soon

This could be confusing, even if it isn't wrong, but it's incomplete.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/536011
