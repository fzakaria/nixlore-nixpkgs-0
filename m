From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swtpm: 0.10.1 -> 0.10.1-unstable-2026-05-21
Date: Sat, 30 May 2026 06:52:07 +0000
Message-ID: <524592.rc3328335191@nixpkgs.nixlore.dev>
In-Reply-To: <524592.rc3328334066@nixpkgs.nixlore.dev>
References: <524592@nixpkgs.nixlore.dev> <524592.rc3328334066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524592#discussion_r3328335191
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -224,30 +233,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +    # TODO: remove the following patch when systemd v261 is released.
> +    # see upstream PR: https://github.com/systemd/systemd/pull/41232
> +    (fetchpatch {
> +      url = "https://github.com/systemd/systemd/commit/df45055942330fcd2b77389e449905e7f6ca34ec.patch";
> +      hash = "sha256-PDh4mP9rYGCglp25346nExU2v6P0WYPfLZgu+YwzZ9c=";
> +    })
>    ]

Basically a dupe of https://github.com/NixOS/nixpkgs/pull/523026, i have no idea how/why that got in here...
