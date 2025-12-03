From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codesnap-nvim: 1.6.3 -> 2.0.0
Date: Wed, 03 Dec 2025 21:15:13 +0000
Message-ID: <467565.c3608868998@nixpkgs.nixlore.dev>
In-Reply-To: <467565@nixpkgs.nixlore.dev>
References: <467565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467565#issuecomment-3608868998
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why i'm getting a different behavior now after updating my flake inputs... Still works fine on macos, but ugh my clipboard on nixos is so broken.
```bash
runtime error: Failed to copy snapshot data to clipboard
stack traceback:
	[C]: in function 'copy'
	...myNeovimPackages/opt/codesnap.nvim/lua/codesnap/init.lua: in function ''
	...yckxir-vimplugin-codesnap.nvim-2.0.0/plugin/codesnap.lua: in function <...yckxir-vimplugin-codesnap.nvim-2.0.0/plugin/codesnap.lua:0>
	[C]: in function 'xpcall'
	...yckxir-vimplugin-codesnap.nvim-2.0.0/plugin/codesnap.lua: in function ''
	...yckxir-vimplugin-codesnap.nvim-2.0.0/plugin/codesnap.lua: in function <...yckxir-vimplugin-codesnap.nvim-2.0.0/plugin/codesnap.lua:0>
```
