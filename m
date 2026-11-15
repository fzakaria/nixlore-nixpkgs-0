From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aioquic_1_2: move to proper package; mitmproxy: use aioquic_1_2 properly
Date: Sun, 15 Nov 2026 23:20:45 +0000
Message-ID: <588368.rc4580707167@nixpkgs.nixlore.dev>
In-Reply-To: <588368.patch.f495b8e18353@nixpkgs.nixlore.dev>
References: <588368@nixpkgs.nixlore.dev> <588368.patch.f495b8e18353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588368#discussion_r4580707167
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioquic_1_2/default.nix b/pkgs/development/python-modules/aioquic_1_2/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  __darwinAllowLocalNetworking = true;
> +
> +  meta = {
> +    description = "Implementation of QUIC and HTTP/3";
> +    homepage = "https://github.com/aiortc/aioquic";
> +    changelog = "https://github.com/aiortc/aioquic/blob/${version}/docs/changelog.rst";
> +    license = lib.licenses.bsd3;
> +    maintainers = [ ];

@SuperSandro2000 Packages need a maintainer.
