From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: find required deps for a parser
Date: Sun, 11 Jan 2026 13:53:20 +0000
Message-ID: <478853.r3647696018@nixpkgs.nixlore.dev>
In-Reply-To: <478853@nixpkgs.nixlore.dev>
References: <478853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478853#pullrequestreview-3647696018
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Queries would be installed by the respective installed queries. By adding a `requires` parameter that defaults to an empty list.

For example, no parser should include, `ecma`, `jsx` or `html_tags` in their `requires`, since it doesn't have any parser
