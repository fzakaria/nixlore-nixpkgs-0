From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtkclient: Init at 2.0.1/HEAD
Date: Wed, 15 Oct 2025 21:59:41 +0000
Message-ID: <447819.c3408462989@nixpkgs.nixlore.dev>
In-Reply-To: <447819@nixpkgs.nixlore.dev>
References: <447819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447819#issuecomment-3408462989
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timschumi The only things I think your package could benefit from would be:

- https://github.com/NixOS/nixpkgs/pull/447819/files#diff-1d9f1d23cf9379d636139e702e421a184f4b215ef941276a6875464b02e15a46R23-R26
  (these are build dependencies of `mtkclient`, as defined on their README)
- https://github.com/NixOS/nixpkgs/pull/447819/files#diff-1d9f1d23cf9379d636139e702e421a184f4b215ef941276a6875464b02e15a46R50
  So that legacy references to `mtkclient` still work.

Other than that, I think we can close my package as a dupe of yours, and I'll update the Flake I created as a PR for `mtkclient` once yours is merged and backported.
