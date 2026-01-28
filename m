From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-jsonc: init
Date: Wed, 28 Jan 2026 12:34:30 +0000
Message-ID: <478810.r3716477356@nixpkgs.nixlore.dev>
In-Reply-To: <478810@nixpkgs.nixlore.dev>
References: <478810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478810#pullrequestreview-3716477356
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

This was the parser used by nvim-treesitter until the recent culling of everything not on GH (https://github.com/nvim-treesitter/nvim-treesitter/pull/8316).

*edit*: The comments in that PR appear to indicate the plain json parser works for jsonc. IMO that's not a reason to _not_ package here in itself, however the upstream also appears to be on an older version of TS (0.19.0) which could complicate future builds if there are no plans to maintain. @WhyNotHugo since you seem to have an account here too, any thoughts / preferences from your side?

Reviewed-by: kimburgess <kimburgess@users.noreply.github.com>
