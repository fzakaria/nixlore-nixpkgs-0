From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: support cross-compilation of Rust build.rs script
Date: Fri, 05 Jun 2026 10:36:13 +0000
Message-ID: <526949.c4630610651@nixpkgs.nixlore.dev>
In-Reply-To: <526949@nixpkgs.nixlore.dev>
References: <526949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526949#issuecomment-4630610651
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is essentially a dupe of #526197 at this point. That PR only brings `buildPackages.stdenv.cc` into `depsBuildBuild` if we're cross-compiling, whereas this PR does so unconditionally. I don't have a particular preference between the two.
