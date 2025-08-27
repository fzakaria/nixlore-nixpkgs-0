From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: add a shebang to the stats comparison script
Date: Wed, 27 Aug 2025 22:46:03 +0000
Message-ID: <437697.rc2305480114@nixpkgs.nixlore.dev>
In-Reply-To: <437697.patch.5071f05fcaef@nixpkgs.nixlore.dev>
References: <437697@nixpkgs.nixlore.dev> <437697.patch.5071f05fcaef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437697#discussion_r2305480114
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
> @@ -1,3 +1,6 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i "python3 -I" -p "python3.withPackages(ps: with ps; [ numpy pandas scipy ])"

Here's the production caller.

https://github.com/NixOS/nixpkgs/blob/0e40a79efc82e840e7f58ab01c0d8e7ca6840883/ci/eval/compare/default.nix#L128-L134
