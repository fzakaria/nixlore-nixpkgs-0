From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvim-treesitter/update.py: source from nvim-treesitter derivation
Date: Thu, 30 Jul 2026 01:16:40 +0000
Message-ID: <547258.c5125196273@nixpkgs.nixlore.dev>
In-Reply-To: <547258@nixpkgs.nixlore.dev>
References: <547258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547258#issuecomment-5125196273
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Can we assume nvim-treesitter will be updated before the grammars?

The updater only calls this grammar updater when `nvim-treesitter` had an update. So it will always update only after upstream has. 

The only reason we went the `nurr` route was because they got rid of the lockfile and I didn't want to deal with parsing lua from python. But, if we already have the work done here, we can cut out the middle man and just use `nvim-treesitter` again.
