From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tink-tinkey: init at 1.14.1
Date: Mon, 23 Mar 2026 06:27:41 +0000
Message-ID: <502320.rc2973125059@nixpkgs.nixlore.dev>
In-Reply-To: <502320.patch.09ed0ff73ac6@nixpkgs.nixlore.dev>
References: <502320@nixpkgs.nixlore.dev> <502320.patch.09ed0ff73ac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502320#discussion_r2973125059
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tink-tinkey/package.nix b/pkgs/by-name/ti/tink-tinkey/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +    repo = "bazel-central-registry";
> +    rev = "3f863a3f35f31b61982d813835d8637b3d93d87a";
> +    hash = "sha256-BsxP3GrS98ubIAkFx/c4pB1i97ZZL2TijS+2ORnooww=";
> +  };
> +  bazelDeps = import ./bazel-deps.nix {
> +    fetchurl =
> +      args:
> +      stdenv.mkDerivation {

```suggestion
      stdenvNoCC.mkDerivation {
```
