From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cachix on darwin
Date: Mon, 17 Nov 2025 17:47:27 +0000
Message-ID: <461651.c3543138661@nixpkgs.nixlore.dev>
In-Reply-To: <461651@nixpkgs.nixlore.dev>
References: <461651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461651#issuecomment-3543138661
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I left a comment on the MR that implemented the linker changes: https://gitlab.haskell.org/ghc/ghc/-/merge_requests/12264#note_645270

> I think the reason we're seeing this is that TemplateHaskell reuses ghci infrastructure,

Yes, I noticed that TemplateHaskell seemed to be a trigger for this.

> Perhaps we could make the patch behavior conditional on an environment variable that we set when building packages that need it?

That makes sense to me until there's a fix upstream. Thoughts @sternenseemann ?
