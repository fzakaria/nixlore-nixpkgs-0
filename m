From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Sun, 04 Oct 2026 18:02:10 +0000
Message-ID: <491344.rc4178716070@nixpkgs.nixlore.dev>
In-Reply-To: <491344.rc3684132427@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.rc3684132427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r4178716070
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,434 @@
> [...]
> +  ];
> +
> +  pnpmDeps = fetchPnpmDeps {
> +    pname = "${finalAttrs.pname}-pnpm-deps";
> +    inherit (finalAttrs) version src;
> +    inherit pnpm;
> +    fetcherVersion = 4;
> +    hash = "sha256-iTeMC/DnMwKN3DhWMikywKcrExmmAcYl6tzmCPt7noY=";

Refreshed the [pnpm dependency hash](https://github.com/NixOS/nixpkgs/blob/4d03b97ebc62118f88d90c5f2442ea9d79a5eb94/pkgs/by-name/vo/vortex/package.nix#L104-L111) from the hosted result. Both `vortex` and its packaging tests now pass in the [current-head build](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37221990452).

AI-assisted: OpenCode (Sol-6.1).
