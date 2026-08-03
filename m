From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.e2b: 1.5.1 -> 2.35.0, python3Packages.e2b-code-interpreter: 1.5.1 -> 2.9.0
Date: Mon, 03 Aug 2026 21:12:11 +0000
Message-ID: <546306.rc3707712110@nixpkgs.nixlore.dev>
In-Reply-To: <546306.patch.0449d940743f@nixpkgs.nixlore.dev>
References: <546306@nixpkgs.nixlore.dev> <546306.patch.0449d940743f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546306#discussion_r3707712110
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/connectrpc/default.nix b/pkgs/development/python-modules/connectrpc/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Server and client runtime library for Connect RPC";
> +    homepage = "https://github.com/connectrpc/connect-py";
> +    changelog = "https://github.com/connectrpc/connect-py/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.asl20;
> +    maintainers = [ ];

Add yourself to maintainers
