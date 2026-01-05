From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.kulala.nvim: 5.3.3-unstable-2025-12-16 -> 5.3.3-unstable-2025-12-25
Date: Mon, 05 Jan 2026 22:25:12 +0000
Message-ID: <477106.c3712296893@nixpkgs.nixlore.dev>
In-Reply-To: <477106@nixpkgs.nixlore.dev>
References: <477106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477106#issuecomment-3712296893
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the patch is no longer necessary.

This looks premature, https://github.com/mistweaverco/kulala.nvim/pull/801 is what will include it in the update to main that we pull from. https://github.com/mistweaverco/kulala.nvim/pull/789 is the pr merge that it got bumped to include (it has a follow up docs commit)

The current state of the package is back to throwing the errors about nvim-treesitter until that main branch is updated with your fix.
