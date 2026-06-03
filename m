From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] requireFile: use stdenvNoCC
Date: Wed, 03 Jun 2026 14:40:43 +0000
Message-ID: <526409.rc3349397819@nixpkgs.nixlore.dev>
In-Reply-To: <526409.patch.cdf24c1fec6c@nixpkgs.nixlore.dev>
References: <526409@nixpkgs.nixlore.dev> <526409.patch.cdf24c1fec6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526409#discussion_r3349397819
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test/requireFile.nix b/pkgs/build-support/trivial-builders/test/requireFile.nix

I personally think `tests.trivial-builders.overriding` would fit better, but that file looks a bit messy. We could move the test there in future PRs after tidying up the existing test framework.

I think it is okay to keep this new test separate for now.
