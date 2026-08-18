From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options: add `mkEnabledOption`
Date: Tue, 18 Aug 2026 13:55:14 +0000
Message-ID: <553735.c5329193556@nixpkgs.nixlore.dev>
In-Reply-To: <553735@nixpkgs.nixlore.dev>
References: <553735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553735#issuecomment-5329193556
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And about `example`, it is used by one of the LSP `nixd` or `nil` (one of those two) for auto completions which is handy,

If they have access to `example` then they have access to `type` and `default`. Also `true`/`false` should always be there as an autocomplete option anyway... It seems backwards that nixpkgs would have to maintain redundant information for `nixd`.
