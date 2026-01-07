From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lua transitive dependencies not handled with vim plugins
Date: Wed, 07 Jan 2026 00:20:44 +0000
Message-ID: <477599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477599
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you try to install vimPlugins.neorg, it doesn't see the lua-utils.nvim lua dependency. There was an attempt here https://github.com/NixOS/nixpkgs/pull/303927 . I will try to have a stab at it, possibly doing it the same as for python deps.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477599
