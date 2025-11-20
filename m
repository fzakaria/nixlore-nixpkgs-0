From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] models-dev: 0-unstable-2025-11-17 -> 0-unstable-2025-11-20
Date: Thu, 20 Nov 2025 15:53:08 +0000
Message-ID: <463486.c3558791040@nixpkgs.nixlore.dev>
In-Reply-To: <463486@nixpkgs.nixlore.dev>
References: <463486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463486#issuecomment-3558791040
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What is the motivation for moving away from the `finalAttrs` pattern? Does this new derivation still permits overriding?
> > Otherwise LGTM
> 
> The base structure remains unchanged - we're simply using a `let ... in` expression, which is a common pattern for packages with subpackages. I think using this approach improves readability.

Fine by me!
