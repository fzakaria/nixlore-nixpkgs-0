From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: drop
Date: Sat, 14 Mar 2026 19:07:44 +0000
Message-ID: <499611.rc2935693929@nixpkgs.nixlore.dev>
In-Reply-To: <499611.patch.c17119d4cb0e@nixpkgs.nixlore.dev>
References: <499611@nixpkgs.nixlore.dev> <499611.patch.c17119d4cb0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499611#discussion_r2935693929
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
> @@ -718,12 +718,6 @@
> [...]
>      "index.html#module-services-suwayomi-server-extra-config"
>    ],
> -  "module-services-immich": [
> -    "index.html#module-services-immich"
> -  ],
> -  "module-services-immich-vectorchord-migration": [
> -    "index.html#module-services-immich-vectorchord-migration"
> -  ],

These shouldn't be dropped out of existence. It beats the point of the redirects system.

A change like [done here](https://github.com/NixOS/nixpkgs/pull/417025/changes#diff-8e9034e569678f9c67bf82087ff7dced3b18de5491707988a43fb8979a82794f) should be made, so that old links continue to work.
