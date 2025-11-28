From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/tests: move throwTestFailures tests to standalone script
Date: Fri, 28 Nov 2025 20:24:01 +0000
Message-ID: <465418.rc2572443564@nixpkgs.nixlore.dev>
In-Reply-To: <465418.patch.649a766e3560@nixpkgs.nixlore.dev>
References: <465418@nixpkgs.nixlore.dev> <465418.patch.649a766e3560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465418#discussion_r2572443564
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/debug.sh b/lib/tests/debug.sh
> @@ -0,0 +1,80 @@
> +#!/usr/bin/env bash

It would be great for this to be a more general script, but it's far from the first shell script in nixpkgs...
