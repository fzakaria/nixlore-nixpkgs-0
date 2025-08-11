From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulse-visualizer: init at 1.2.2
Date: Mon, 11 Aug 2025 10:03:01 +0000
Message-ID: <432723.rc2266219285@nixpkgs.nixlore.dev>
In-Reply-To: <432723.patch.b7b779cba5f9@nixpkgs.nixlore.dev>
References: <432723@nixpkgs.nixlore.dev> <432723.patch.b7b779cba5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432723#discussion_r2266219285
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulse-visualizer/package.nix b/pkgs/by-name/pu/pulse-visualizer/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "pulse-visualizer";
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Beacroxx";
> +    repo = "pulse-visualizer";
> +    rev = "882d6072f651ae00fcba66c9c2d5df2835b6cf61";

```suggestion
    tag = "v${finalAttrs.version}";
```
