From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-textobjects: 0-unstable-2025-12-27 -> 0-unstable-2026-01-03
Date: Thu, 08 Jan 2026 13:30:37 +0000
Message-ID: <477513.c3723891227@nixpkgs.nixlore.dev>
In-Reply-To: <477513@nixpkgs.nixlore.dev>
References: <477513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477513#issuecomment-3723891227
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when nvim-treesitter-legacy was added, the dependency of nvim-treesitter-textobjects was accidentally changed back to the legacy version (not the main version) which likely pulled in both the main and the legacy version of nvim treesitter (which causes breakage)

i don’t think this PR is needed but it also doesn’t hurt to merge
