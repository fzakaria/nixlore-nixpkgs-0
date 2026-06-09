From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] diffutils: enableParallelBuilding
Date: Tue, 09 Jun 2026 23:03:43 +0000
Message-ID: <530048.c4664885339@nixpkgs.nixlore.dev>
In-Reply-To: <530048@nixpkgs.nixlore.dev>
References: <530048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530048#issuecomment-4664885339
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so sad. we need ca-derivations asap

From what I can tell, this is currently stuck on https://github.com/NixOS/nix side of things?

It feels like the feature had seriously stagnated.

`nix copy` has been broken with `ca-derivations` [for nearly three years](https://github.com/NixOS/nix/issues/8957).

IIRC, `lix` tore out this feature entirely in their fork due to it being incomplete, but complicating the rest of the codebase considerably.

Are there some technical difficulties or is there just a lack of push for it?
