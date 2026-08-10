From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rekor-tiles: init at 2.4.2
Date: Mon, 10 Aug 2026 17:33:40 +0000
Message-ID: <537816.rc3751868723@nixpkgs.nixlore.dev>
In-Reply-To: <537816.patch.6e2c477e61cb@nixpkgs.nixlore.dev>
References: <537816@nixpkgs.nixlore.dev> <537816.patch.6e2c477e61cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537816#discussion_r3751868723
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rekor-tiles/package.nix b/pkgs/by-name/re/rekor-tiles/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X sigs.k8s.io/release-utils/version.gitVersion=v${finalAttrs.version}"
> +    "-X sigs.k8s.io/release-utils/version.gitTreeState=clean"
> +  ];
> +
> +  # workaround for subPackages + __structuredAttrs:
> +  # see https://github.com/NixOS/nixpkgs/issues/519801

That is fixed by now, please retry
