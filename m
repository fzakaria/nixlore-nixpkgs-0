From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: fix local full eval
Date: Thu, 11 Sep 2025 18:13:55 +0000
Message-ID: <442035.c3282130539@nixpkgs.nixlore.dev>
In-Reply-To: <442035@nixpkgs.nixlore.dev>
References: <442035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442035#issuecomment-3282130539
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's put it this way: We could *pretend* to not do IFD in the CI case, because we serialize the steps there anyway (not much difference to what happens in the IFD case, actually, because we have multiple eval / build steps alternating, too). But it's hard, without rewriting the diff + compare parts to not rely on nix code, to avoid IFD for the local evaluation.

I don't think it's worthy or relevant goal either. IFD is perfectly fine here.
