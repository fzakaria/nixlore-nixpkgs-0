From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: find required deps for a parser
Date: Sat, 10 Jan 2026 23:50:59 +0000
Message-ID: <478853.c3733696469@nixpkgs.nixlore.dev>
In-Reply-To: <478853@nixpkgs.nixlore.dev>
References: <478853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478853#issuecomment-3733696469
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't we add the `requiredQueries` for queries instead of parsers? So we could install a parser without installing those queries. Also, there are some `requires` stuff that also require parsers, these should be dependencies of those parsers.
