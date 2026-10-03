From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zyris: init at 0.2.1
Date: Sat, 03 Oct 2026 23:06:30 +0000
Message-ID: <567553.rc4175310458@nixpkgs.nixlore.dev>
In-Reply-To: <567553.patch.ac0e0804e97a@nixpkgs.nixlore.dev>
References: <567553@nixpkgs.nixlore.dev> <567553.patch.ac0e0804e97a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567553#discussion_r4175310458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zy/zyris/package.nix b/pkgs/by-name/zy/zyris/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "zyris";
> +  version = "0.2.1";
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  # The upstream build downloads ONNX Runtime at build time, so the released .deb is repackaged.

Why are we not patching that to use our onnxruntime?
