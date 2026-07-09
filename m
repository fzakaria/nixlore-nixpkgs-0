From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastapi: remove strictDeps already set by default
Date: Thu, 09 Jul 2026 22:10:31 +0000
Message-ID: <540126.r4667111396@nixpkgs.nixlore.dev>
In-Reply-To: <540126@nixpkgs.nixlore.dev>
References: <540126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540126#pullrequestreview-4667111396
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you build this on top of the most recent staging, or at least on top of https://github.com/NixOS/nixpkgs/pull/536200? I remember having to add httpx2 to fastapi's nativeCheckInputs there: https://github.com/NixOS/nixpkgs/commit/51a78ab3e1e36ff14e6cfe560f1a65f6fc74a06a
