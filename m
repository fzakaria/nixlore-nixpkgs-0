From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/utils: add regressions tests to genJqSecretsReplacement
Date: Mon, 23 Mar 2026 22:32:30 +0000
Message-ID: <495933.c4114139973@nixpkgs.nixlore.dev>
In-Reply-To: <495933@nixpkgs.nixlore.dev>
References: <495933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495933#issuecomment-4114139973
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did I do something wrong in the nested tests? I don’t know what to expect for CI here.

You added an attribute `utils` to the list of tests. The CI jobs you see are deducing the attributes to check from the commit message (or was it PR title?), so they end up with `nixos/utils` here, which isn't a valid derivation. 

Your commit message seems fine. One can manually ask ofborg to run one or more specific tests, which I did in my last comment above.
