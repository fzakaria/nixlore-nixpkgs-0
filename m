From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: assert that `env` is an attrset
Date: Fri, 18 Jul 2025 13:29:56 +0000
Message-ID: <426211.c3089492330@nixpkgs.nixlore.dev>
In-Reply-To: <426211@nixpkgs.nixlore.dev>
References: <426211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426211#issuecomment-3089492330
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will have to test more, but I think `assert` might in general not be caught by Eval.

It's essentially this already known issue: https://github.com/NixOS/nixpkgs/issues/397184#issuecomment-2798930036

Edit: Also note my conclusion in https://github.com/NixOS/nixpkgs/issues/397184#issuecomment-2873688261.
