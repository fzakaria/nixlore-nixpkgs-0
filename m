From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Mon, 15 Dec 2025 15:37:15 +0000
Message-ID: <452275.c3656305934@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3656305934
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto I've rebased onto https://github.com/NixOS/nixpkgs/pull/408414 and marked as draft
I'm **not** taking the `tree-sitter-grammars` package set and overriding it with the versions specified upstream because many grammars were missing, instead I'm generating a custom package set using the new `buildGrammar` function with only a few minimal overrides. What do you think?
