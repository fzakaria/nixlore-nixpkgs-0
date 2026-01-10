From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-{devedition,beta}-unwrapped: 146.0b9 -> 147.0b9
Date: Sat, 10 Jan 2026 00:29:41 +0000
Message-ID: <478573.rc2678007804@nixpkgs.nixlore.dev>
In-Reply-To: <478573.rc2677979817@nixpkgs.nixlore.dev>
References: <478573@nixpkgs.nixlore.dev> <478573.rc2677979817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478573#discussion_r2678007804
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
> @@ -581,7 +582,16 @@ buildStdenv.mkDerivation {
> [...]
> +      if (lib.versionAtLeast version "147") then
> +        icu78
> +      else if (lib.versionAtLeast version "138") then
> +        icu77
> +      else
> +        icu73
> +    )
> +  ]

Yeah, no version under 138 in tree anymore.
