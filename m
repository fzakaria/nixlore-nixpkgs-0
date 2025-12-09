From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl, fetchgit: use `__structuredAttrs = true` and pass `curlOptsList` and `sparseCheckout` as lists
Date: Tue, 09 Dec 2025 11:48:01 +0000
Message-ID: <464475.c3631842002@nixpkgs.nixlore.dev>
In-Reply-To: <464475@nixpkgs.nixlore.dev>
References: <464475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464475#issuecomment-3631842002
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this PR also converts the `fetchgit`-constructed FOD to use `__structuredAttrs = true` and passes `sparseCheckout` as a list.

This is passed, but not used, correct? Aka it uses `sparseCheckoutText` anyway.
