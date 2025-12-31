From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superseedr: init at 0.9.29
Date: Wed, 31 Dec 2025 22:49:54 +0000
Message-ID: <475721.rc2655952353@nixpkgs.nixlore.dev>
In-Reply-To: <475721.patch.3c4ed1da4dd4@nixpkgs.nixlore.dev>
References: <475721@nixpkgs.nixlore.dev> <475721.patch.3c4ed1da4dd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475721#discussion_r2655952353
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/superseedr/package.nix b/pkgs/by-name/su/superseedr/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "superseedr";
> +  version = "0.9.29";
> +
> +  src = fetchFromGitHub {
> +    owner = "Jagalite";
> +    repo = "superseedr";
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
