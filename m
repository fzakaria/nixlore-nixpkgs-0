From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: add parser and query dependencies
Date: Fri, 16 Jan 2026 22:57:13 +0000
Message-ID: <480516.c3762150496@nixpkgs.nixlore.dev>
In-Reply-To: <480516@nixpkgs.nixlore.dev>
References: <480516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480516#issuecomment-3762150496
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it on my configuration which is not using `withPlugins` anymore, my mistake. I just assumed it would work since the wrapper would've handled it, but `symlinkJoin`, doesn't preserve the `passthru`s. So, I will handle the dependencies in `withPlugins` for now, until your PR gets merged
