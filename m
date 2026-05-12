From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cutlass: init at 0.4.0
Date: Tue, 12 May 2026 23:34:09 +0000
Message-ID: <519338.rc3230477934@nixpkgs.nixlore.dev>
In-Reply-To: <519338.patch.4ebd3d12445c@nixpkgs.nixlore.dev>
References: <519338@nixpkgs.nixlore.dev> <519338.patch.4ebd3d12445c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519338#discussion_r3230477934
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cutlass/default.nix b/pkgs/development/python-modules/cutlass/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  matplotlib,
> +
> +  # tests
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "cutlass";

The naming won't cause issues? (NV cutlass).
