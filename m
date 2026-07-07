From: "Coca162" <Coca162@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] npins: 0.4.1 -> 0.5.0
Date: Tue, 07 Jul 2026 11:48:41 +0000
Message-ID: <538719.c4903436969@nixpkgs.nixlore.dev>
In-Reply-To: <538719@nixpkgs.nixlore.dev>
References: <538719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538719#issuecomment-4903436969
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only a user already on unstable could do that, someone on a release wouldn't be able to.

Unless you mean a specific use case of lockfile mode that shouldn't be a issue (or not having nixpkgs pinned). Otherwise you can do `nix-shell -E "import (import ./npins).nixpkgs {}" -A npins` to get a shell with the newer npins version. Its a bit chunky but this doesn't sound like a scenario that'd often come up anyhow (and something that as piegames said should be available in a dev shell).
