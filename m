From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Thu, 23 Oct 2025 19:28:44 +0000
Message-ID: <444225.r3372191316@nixpkgs.nixlore.dev>
In-Reply-To: <444225@nixpkgs.nixlore.dev>
References: <444225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444225#pullrequestreview-3372191316
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It's impossible to meaningfully review this PR for aarch64-darwin until 
https://github.com/NixOS/nixpkgs/pull/453099#issuecomment-3434146011 
https://github.com/NixOS/nixpkgs/pull/449539#issuecomment-3436129305
is resolved. Too many of the relevant packages depend on sbcl.

https://hydra.nixos.org/job/nixpkgs/trunk/sbcl.aarch64-darwin
https://hydra.nixos.org/build/310740111
https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+base%3Amaster+label%3A%224.workflow%3A+staging%22
