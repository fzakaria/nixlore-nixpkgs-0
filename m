From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuspell: build man pages in separate derivation
Date: Wed, 27 Aug 2025 16:42:53 +0000
Message-ID: <437567.c3228959835@nixpkgs.nixlore.dev>
In-Reply-To: <437567@nixpkgs.nixlore.dev>
References: <437567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437567#issuecomment-3228959835
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Abusing the fact that nothing actually checks whether an attribute is an output or a passthru attribute is pretty hacky and we shouldn't be relying on this, I think. It _is_ pretty neat, but again, not something we should be doing in Nixpkgs, I feel.

Alternatively, we could work towards making sure that it will always work with either output *or* passthru.
