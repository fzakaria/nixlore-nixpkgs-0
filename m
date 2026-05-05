From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-merge-bot: grammar maintainers can't merge tree-sitter grammar updates
Date: Tue, 05 May 2026 14:02:12 +0000
Message-ID: <516770.c4379988905@nixpkgs.nixlore.dev>
In-Reply-To: <516770@nixpkgs.nixlore.dev>
References: <516770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516770#issuecomment-4379988905
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does revert bring back ? tree-sitter is now by-name which is a positive

Two reasons IMO:
a. RFC 140 doesn't address package sets (they are mentioned in the "Future work" section), I'm not against having package sets in `by-name` but before it would be better formalizing the proper way of doing it (like in RFC 197)
b. with #513355 the maintainers of `tree-sitter` are able to merge also the grammars through the bot, which is not the expected behavior


The first point is not the end of the world but the second one could raise (not serious though) security concerns I believe.
