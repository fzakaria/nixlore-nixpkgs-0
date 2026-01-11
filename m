From: "ryuryu333" <ryuryu333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bats: add usage example to longDescription
Date: Sun, 11 Jan 2026 07:04:31 +0000
Message-ID: <478728.c3734138766@nixpkgs.nixlore.dev>
In-Reply-To: <478728@nixpkgs.nixlore.dev>
References: <478728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478728#issuecomment-3734138766
X-GitHub-Login: ryuryu333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree that making it more discoverable is good.
> 
> I'm not sure I've seen usage notes in a longDescription before and the meta chapter doesn't comment either way, so I'll defer to the approval from @Aleksanaa on that point.

Thanks for the review.

Regarding the inclusion of usage notes in `longDescription`, I believe `dbt` serves as a precedent. It uses `longDescription` to document how to use the `withAdapters` function, which makes the feature discoverable in `Nixpkgs Package Search` results.

Reference:
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/dbt-core/default.nix#L106
