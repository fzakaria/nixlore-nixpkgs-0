From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fex: update to qt6, make qt optional
Date: Wed, 10 Sep 2025 21:35:16 +0000
Message-ID: <432411.c3276628685@nixpkgs.nixlore.dev>
In-Reply-To: <432411@nixpkgs.nixlore.dev>
References: <432411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432411#issuecomment-3276628685
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting that it broke in the thunk generator. Not sure how it was finding openssl and/or libxml2 before, perhaps through propagated inputs or something.

I added a `fex-headless` alias like you suggested and verified that both build, pass tests, and work for running Bash now. I plan to cleanup the derivation further in later PRs, e.g. simplifying the toolchains and removing the config path patches, but for now I think it's important to at least update it to Qt6 so it's not stuck on Qt5.
