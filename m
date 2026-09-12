From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.9.0 -> 1.9.1
Date: Sat, 12 Sep 2026 17:05:12 +0000
Message-ID: <562613.c5647380915@nixpkgs.nixlore.dev>
In-Reply-To: <562613@nixpkgs.nixlore.dev>
References: <562613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562613#issuecomment-5647380915
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I don't think `cargoTestCommand` is a thing in nixpkgs.  The string doesn't appear in the repo.  [It's a `crane`-specific feature.](https://crane.dev/API.html)

(I noticed because the build was taking forever as it was trying to build all the integration tests in parallel.)

So, I think we need to remove the `cargoTestCommand` line and bring back the `checkType` thing.
