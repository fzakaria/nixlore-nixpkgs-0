From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cuda-bindings: init at 12.8.0
Date: Fri, 23 Jan 2026 23:46:22 +0000
Message-ID: <482638.rc2723196953@nixpkgs.nixlore.dev>
In-Reply-To: <482638.rc2723168939@nixpkgs.nixlore.dev>
References: <482638@nixpkgs.nixlore.dev> <482638.rc2723168939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482638#discussion_r2723196953
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cuda-bindings/default.nix b/pkgs/development/python-modules/cuda-bindings/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +
> +  # passthru
> +  cuda-bindings,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "cuda-bindings";
> +  version = "12.8.0";

Yes, maybe I should enforce it explicitly...
