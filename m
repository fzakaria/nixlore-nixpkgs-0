From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvim-treesitter-parsers: move env variable into env for structuredAttrs
Date: Mon, 25 May 2026 17:49:36 +0000
Message-ID: <524049.r4358123062@nixpkgs.nixlore.dev>
In-Reply-To: <524049@nixpkgs.nixlore.dev>
References: <524049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524049#pullrequestreview-4358123062
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The derivations (checked by evaluating and checking the `.drv` file) look correct. And the tree-sitter grammars I tested build.

Specifically, I tested:

1. tree-sitter-just
2. tree-sitter-cpp
3. tree-sitter-markdown

Reviewed-by: Stebalien <Stebalien@users.noreply.github.com>
