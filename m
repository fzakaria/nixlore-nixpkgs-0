From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minfeatures: init from minver.nix
Date: Mon, 18 Aug 2025 18:01:51 +0000
Message-ID: <433057.c3197901499@nixpkgs.nixlore.dev>
In-Reply-To: <433057@nixpkgs.nixlore.dev>
References: <433057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433057#issuecomment-3197901499
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if it would be possible to have CI that evaluates nixpkgs with an overridden/replaced/shadowed `builtins`, to enforce we only use builtins that are explicitly listed in minfeatures? Or maybe this could be done more easily via nixpkgs-vet?

Yeah, I think this is better done via static linting in nixpkgs-vet, which should require much fewer resources.

(I do agree on not adding it to this PR for sure)
