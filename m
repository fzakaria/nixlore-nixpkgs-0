From: "Holiu618" <Holiu618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.canvasapi: init at 3.6.0
Date: Mon, 26 Oct 2026 05:44:47 +0000
Message-ID: <578802.rc4374285343@nixpkgs.nixlore.dev>
In-Reply-To: <578802.rc4374282853@nixpkgs.nixlore.dev>
References: <578802@nixpkgs.nixlore.dev> <578802.rc4374282853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578802#discussion_r4374285343
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/canvasapi/default.nix b/pkgs/development/python-modules/canvasapi/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  requests,
> +
> +  # tests
> +  pytestCheckHook,
> +  requests-mock,
> +}:
> +
> +buildPythonPackage rec {

Use `finalAttrs` instead of `rec`
