From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] librewolf-bin-unwrapped: adopt, bump
Date: Thu, 01 Jan 2026 02:21:41 +0000
Message-ID: <475582.c3703179459@nixpkgs.nixlore.dev>
In-Reply-To: <475582@nixpkgs.nixlore.dev>
References: <475582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475582#issuecomment-3703179459
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if the bin version is not lower than LibreWolf, there is no risk

I would quibble with this: given what LordGrimmauld said in #475727, it seems librewolf could use some more maintenance/committers too.

Although I don't think that what you propose is unreasonable, setting knownVulnerabilities unconditionally makes more sense to me: the policy violation does not depend on the current librewolf and librewolf-bin versions.
