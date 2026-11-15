From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elmPackages.{elm,elm-test}: 0.19.2 -> 0.19.3
Date: Sun, 15 Nov 2026 16:09:13 +0000
Message-ID: <588358.c6897385837@nixpkgs.nixlore.dev>
In-Reply-To: <588358@nixpkgs.nixlore.dev>
References: <588358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588358#issuecomment-6897385837
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> don't forget to run nixpkgs-review. There are bunch of things that compile using elmPackages.elm which likely will get broken by this.

I did that already, it's in the description.  Repeating the failures here, with explanation for each (#586525 demonstrates some of this):

`elm-land`:
new build failure with 0.19.3
still waiting for 0.19.2 update to land upstream: https://github.com/elm-land/elm-land/pull/215.
it's been vendored in (#558151), could probably do the same for 0.19.3?

`elmPackages.elm-verify-examples`:
new build failure with 0.19.3
(upstream 0.19.2 update for reference: https://github.com/stoeffel/elm-verify-examples/pull/118)

`elmPackages.elm-xref`:
new build failure with 0.19.3
still waiting for 0.19.2 update to land upstream: https://github.com/zwilias/elm-xref/pull/17
it's been vendored in (#567372), could perhaps do the same for 0.19.3?
however, it does not run successfully with 0.19.2

`elmPackages.elm-test-rs`:
new build failure with 0.19.3
(upstream 0.19.2 update for reference: https://github.com/mpizenberg/elm-test-rs/pull/145)

`elmPackages.elm-doc-preview`:
new build failure with 0.19.3
did not run with 0.19.1
nothing upstream WRT 0.19.2 or 0.19.3 AFAICT

`elmPackages.elm-graphql`:
build began failing with 0.19.2
nothing upstream WRT 0.19.2 or 0.19.3 AFAICT
