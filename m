From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/tests: move throwTestFailures tests to standalone script
Date: Fri, 28 Nov 2025 22:22:14 +0000
Message-ID: <465418.rc2572610994@nixpkgs.nixlore.dev>
In-Reply-To: <465418.rc2572443564@nixpkgs.nixlore.dev>
References: <465418@nixpkgs.nixlore.dev> <465418.rc2572443564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465418#discussion_r2572610994
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/debug.sh b/lib/tests/debug.sh
> @@ -0,0 +1,80 @@
> +#!/usr/bin/env bash

Thanks for the review!
I think this one could actually be covered with `nix-unit`.
@hsjobeki has done some work on moving tests to `nix-unit`, but that work wasn't merge ready because we didn't have a solution for multi-version or multi-implementation testing yet.
