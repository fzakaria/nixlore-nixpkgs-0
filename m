From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/actual: add environmentFile option
Date: Thu, 30 Oct 2025 21:42:43 +0000
Message-ID: <452544.c3470380653@nixpkgs.nixlore.dev>
In-Reply-To: <452544@nixpkgs.nixlore.dev>
References: <452544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452544#issuecomment-3470380653
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You're absolutely right, my apologies. I just looked at the PR being open for 2 weeks and the awaiting review next to your names, I forgot that the automatic reviewer request doesn't work for NixOS module and I manually requested your review.

All good, stuff happens.

> I'm happy to hear there's a standard and more easy to use `genJqSecretsReplacementSnippet` utility and I'm surprised there are not many uses of it considering it's 6 years old.

Definitely needs to become more discoverabe!

> I think for `actual` we can definitely use `utils.genJqSecretsReplacementSnippet`, but some people may prefer using an environment file instead and I don't see a big problem or maintainance burden of keeping both.

Definitely, but I also think we don't need it for actual. Btw `utils.genJqSecretsReplacementSnippet` can be used to hide full JSON subtrees, but that's of course not very practicable if there are secrets in many different places in the json.

> I don't have that strong of an opinion on it, if you think only using `utils.genJqSecretsReplacementSnippet` is the best, it's fine by me and feel free to revert this.

If it doesn't cause to much inconvenience I'd love to go the genJqSecretsReplacementSnippet route.
