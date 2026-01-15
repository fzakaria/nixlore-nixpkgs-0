From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-semver-checks: skip platform specific tests
Date: Thu, 15 Jan 2026 09:39:17 +0000
Message-ID: <480054.c3753787897@nixpkgs.nixlore.dev>
In-Reply-To: <480054@nixpkgs.nixlore.dev>
References: <480054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480054#issuecomment-3753787897
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for context, I asked the upstream maintainer whether our takeaway here that these tests are architecture-specific is correct (which I think it is).
https://github.com/obi1kenobi/cargo-semver-checks/discussions/1546

Maybe in the future upstream can set this up so that the tests are automatically skipped on non-`x86` architectures.
