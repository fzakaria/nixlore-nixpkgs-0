From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix cross compilation
Date: Fri, 05 Jun 2026 10:33:20 +0000
Message-ID: <526197.c4630593902@nixpkgs.nixlore.dev>
In-Reply-To: <526197@nixpkgs.nixlore.dev>
References: <526197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526197#issuecomment-4630593902
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is essentially a dupe of #526949 at this point. That PR brings `buildPackages.stdenv.cc` into `depsBuildBuild` unconditionally, whereas this PR only does so if we're cross compiling. I don't have a particular preference between the two.
