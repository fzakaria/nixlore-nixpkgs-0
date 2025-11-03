From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers: drop figsoda
Date: Mon, 03 Nov 2025 07:43:27 +0000
Message-ID: <455942.r3409768843@nixpkgs.nixlore.dev>
In-Reply-To: <455942@nixpkgs.nixlore.dev>
References: <455942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455942#pullrequestreview-3409768843
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

We have two rebuilds:
- nixos-install-tools
- tests.nixos-functions.nixos-test

Both of these are irrelevant - they just include parts of the nixpkgs source somewhere, so change whenever.

Diff LGTM.

@figsoda thank you! You are welcome back anytime!

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
