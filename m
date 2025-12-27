From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Sat, 27 Dec 2025 06:18:06 +0000
Message-ID: <470883.c3693743743@nixpkgs.nixlore.dev>
In-Reply-To: <470883@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#issuecomment-3693743743
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @HeitorAugustoLN [nvim-treesitter/nvim-treesitter#8375](https://github.com/nvim-treesitter/nvim-treesitter/pull/8375) got merged, could run the `nvim-treesitter` bump again to test. I am doing it locally now.
> 
> EDIT: hmm don't see it getting picked up in my queries after bumping plugin.

Are you using `main` locally? `main` doesn't add queries to the runtimepath unless you install them - could that be the reason?
