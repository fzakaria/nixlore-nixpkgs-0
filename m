From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/config: add regression tests for config
Date: Tue, 11 Aug 2026 00:20:06 +0000
Message-ID: <551178.rc3754405043@nixpkgs.nixlore.dev>
In-Reply-To: <551178.patch.4e82f6249bbf@nixpkgs.nixlore.dev>
References: <551178@nixpkgs.nixlore.dev> <551178.patch.4e82f6249bbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551178#discussion_r3754405043
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
> @@ -45,7 +45,7 @@ jobs:
>              system: aarch64-darwin
>              builds: [shell]
>              desc: shell
> -    name: '${{ matrix.system }}: ${{ matrix.desc }}'
> +    name: "${{ matrix.system }}: ${{ matrix.desc }}"

Unrelated reformatting?
