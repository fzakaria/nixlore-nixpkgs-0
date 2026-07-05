From: "Th1nkK1D" <Th1nkK1D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Sun, 05 Jul 2026 09:01:35 +0000
Message-ID: <471079.c4885470148@nixpkgs.nixlore.dev>
In-Reply-To: <471079@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#issuecomment-4885470148
X-GitHub-Login: Th1nkK1D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see #534888 was merged yesterday which covers at least part of this PR. Can the [kernel definition](https://github.com/codedownio/nixpkgs/blob/cf7043a63819420a57ea57ad514ab52cd4be3ba8/pkgs/applications/editors/jupyter-kernels/r-ark/default.nix) replace the wrapper or is that separate?

Wow, it was merged so fast. 

As I checked and tested, the wrapper still useful because that PR ark doesn't load installed R packages which were prefixed during wrapping in this PR.

Kernel definition is interesting, but I can't figure out how to make it work with other client like Zed yet. (However, I don't think this is matter much as current state of my PR I just use `ark --install` to install kernel spec to my home dir anyway) And, from that PR kernel definition, I think it will use ark package, not sure how can we make ark-wrapper override this.

Now what should be a strategy here considered that PR was already merged?
