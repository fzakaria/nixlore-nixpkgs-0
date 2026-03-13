From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: use default CVC5
Date: Fri, 13 Mar 2026 19:45:48 +0000
Message-ID: <499566.c4057563222@nixpkgs.nixlore.dev>
In-Reply-To: <499566@nixpkgs.nixlore.dev>
References: <499566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499566#issuecomment-4057563222
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hesitant to approve this merge request. I wasn't around for it, but I know in the past we have had problems with using the latest versions of packages (especially z3) instead of the versions bundled with isabelle. We had lemmas passing in general isabelle that could not pass in nixpkgs isabelle. @jvanbruegge would know more, as he was maintainer during that time.

Thus, I am hesitant to approve a version bump to cvc5, just in case new versions of cvc5 cause similar problems to z3. We could remove the replacement of cvc5 with a nixpkgs version and use the bundled statically compiled version that comes with isabelle, or is there a way we can keep an old version of libpolly around as well so you can update while we use the old one?

Edit: spelling ;-;
