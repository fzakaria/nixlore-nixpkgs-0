From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests: run more of them in ci and hydra
Date: Fri, 08 Aug 2025 12:05:17 +0000
Message-ID: <428706.c3167651846@nixpkgs.nixlore.dev>
In-Reply-To: <428706@nixpkgs.nixlore.dev>
References: <428706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428706#issuecomment-3167651846
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that's interesting. Is this failure random or introduced because eval for this PR now takes much more memory?

In either case, we'd have to adjust the chunkSize for CI.

Related: #431459.
