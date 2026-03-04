From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stevenblack: add `whitelistRegex` option
Date: Wed, 04 Mar 2026 19:21:47 +0000
Message-ID: <484658.r3891484387@nixpkgs.nixlore.dev>
In-Reply-To: <484658@nixpkgs.nixlore.dev>
References: <484658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484658#pullrequestreview-3891484387
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tested and functionality works as expected, does not break the existing `whitelist` option either. Overall LGTM, barring the small change from `types.str` -> `types.nonEmptyStr`. Ideally if we had a "regex" type that would be preferred, but we don't (and I don't even know _how_ we'd define that), so this is the next best thing to reduce the surface area for bad values being accepted.
