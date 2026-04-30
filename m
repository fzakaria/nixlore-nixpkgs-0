From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roots: init at 0.4.1
Date: Thu, 30 Apr 2026 15:08:03 +0000
Message-ID: <514745.r4206270980@nixpkgs.nixlore.dev>
In-Reply-To: <514745@nixpkgs.nixlore.dev>
References: <514745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514745#pullrequestreview-4206270980
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to Nixpkgs. Thank you for adding this package.

I understand this work may be partially or entirely generated through artificial intelligence software. Although Nixpkgs does not yet have a specific policy regarding artificially generated contributions, [one is currently being discussed](https://www.github.com/NixOS/nixpkgs/pull/514587), and it seems prudent to wait a couple of weeks for that discussion to be resolved before we can proceed here.

Notably, the consensus there seems to be trending towards outright prohibiting or regulating the use of artificial intelligence, so that commits are clearly labelled with an `Assisted-by:` footer and the responsible human interacting with the artificial intelligence software fully understands the logic implemented by the generated code.

In this case, I am somewhat sceptical that you are completely familiar with Nixpkgs' policies, as the usual PR template detailing the steps to build and test new packages has been replaced with an artificially generated copycat, and it contains some clear hallucinations such as "package categories". More importantly, however, the usual testing steps has been replaced with just a mention of the `checkPhase`, which is implied for Go packages and is not an explicit test done by package maintainers, as these usually entail a combination of manual testing and package/NixOS tests. Finally, your offer to change the name `roots` due to it being generic leads me to believe you have not familiarised yourself with the [package naming conventions](https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-naming).

So, for now, I believe it is best to wait until our conventions on artificial intelligence are finalised before merging this PR. This should hopefully only take a couple of weeks, so please do use the time to read over our contribution guidelines in order to reduce your reliance on artificial intelligence output, as submitting low-effort content may be considered a violation of the [Code of Conduct](https://github.com/NixOS/.github/blob/f4f268fd04262ccc3fbbe3561364b930acbd621d/CODE_OF_CONDUCT.md?plain=1#L26).

I understand that this might not be the response you were expecting, but in a package repository of our magnitude, it is far more important to have a maintainer with a critical understanding of the software they are packaging and the underlying packaging infrastructure than simply adding yet another syntactically correct, but poorly maintained derivation.
