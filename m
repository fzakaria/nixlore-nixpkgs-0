From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.microhs: fix eval
Date: Fri, 17 Apr 2026 19:45:33 +0000
Message-ID: <510899.r4131672495@nixpkgs.nixlore.dev>
In-Reply-To: <510899@nixpkgs.nixlore.dev>
References: <510899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510899#pullrequestreview-4131672495
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can't find the eval error that this fixes, but seeing that `ghc-experimental = null` is already used in the GHC configurations, I think this is a reasonable change.

Reviewed-by: AlexandreTunstall <AlexandreTunstall@users.noreply.github.com>
