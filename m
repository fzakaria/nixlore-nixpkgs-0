From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.axisregistry: 0.4.12 -> 0.4.16
Date: Mon, 04 Aug 2025 00:33:04 +0000
Message-ID: <430701.c3148817716@nixpkgs.nixlore.dev>
In-Reply-To: <430701@nixpkgs.nixlore.dev>
References: <430701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430701#issuecomment-3148817716
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changelog link from `meta.changelog` does not exist. It seems like upstream does not maintain a separate changelog in a file, and also did not write any proper release notes in the Github release this time around either.

https://github.com/googlefonts/axisregistry/releases/tag/v0.4.16

> Fixes v0.4.15. Forgot to pull in changes

Reviewing the actual changes:
https://github.com/googlefonts/axisregistry/compare/v0.4.12...v0.4.16
there seems to be just some minor test fixes *but* it also introduces a new dependency `fontations` and drops `write-fonts` and `skrifa` dependencies.

So we will need to update the package properly in a separate PR.
