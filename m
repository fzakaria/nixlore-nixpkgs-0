From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Mon, 09 Feb 2026 14:07:32 +0000
Message-ID: <452275.c3871934736@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3871934736
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is it possible/does it make sense to run helix without any grammars ? in which case, they could be moved to another output if someone doesn't want to download everything. 

> It would make sense to introduce a helix-unwrapped, similar to neovim-unwrapped, and provide a wrapped helix that allows users to configure or override which grammars are included.

passing a list of grammars might be better than my output suggestion. Can be done later as suggested. My understanding is that derivation closure size remain similar before/after this PR ?
