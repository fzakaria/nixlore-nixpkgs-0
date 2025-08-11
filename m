From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: compare eval consistency and performance between Lix / Nix versions
Date: Mon, 11 Aug 2025 14:39:00 +0000
Message-ID: <427724.rc2266993242@nixpkgs.nixlore.dev>
In-Reply-To: <427724.patch.b523f257ac01@nixpkgs.nixlore.dev>
References: <427724@nixpkgs.nixlore.dev> <427724.patch.b523f257ac01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427724#discussion_r2266993242
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -236,6 +278,91 @@ jobs:
> [...]
> +            const { readFileSync } = require('node:fs')
> +            const path = require('node:path')
> +
> +            const systems = JSON.parse(process.env.SYSTEMS)
> +            const versions = JSON.parse(process.env.VERSIONS)
> +
> +            core.summary.addHeading('Lix/Nix version comparison')
> +            core.summary.addTable(

Fancy 📈
