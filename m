From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] haskellPackages.yesod-csp: 0.2.7.0 -> 0.2.7.1
Date: Tue, 09 Dec 2025 14:08:03 +0000
Message-ID: <469267.c3632452407@nixpkgs.nixlore.dev>
In-Reply-To: <469267@nixpkgs.nixlore.dev>
References: <469267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469267#issuecomment-3632452407
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pSub didn't see you had a backport label set. This won't work, because the hackage bump is not going to be backported.

If you need this on stable, it would have to be a override in `configuration-common.nix`.
