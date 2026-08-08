From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] hwall: init at 1.0.5
Date: Sat, 08 Aug 2026 10:53:21 +0000
Message-ID: <550241.rc3740533161@nixpkgs.nixlore.dev>
In-Reply-To: <550241.patch.7c35684b9de2@nixpkgs.nixlore.dev>
References: <550241@nixpkgs.nixlore.dev> <550241.patch.7c35684b9de2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550241#discussion_r3740533161
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hw/hwall/package.nix b/pkgs/by-name/hw/hwall/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "hwall";
> +  version = "1.0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "pulpul-s";
> +    repo = "HWall";
> +    rev = "d27a5e2d1a690c45ce4c05b3ddc39c9281728e7d";

```suggestion
    tag = ${finalAttrs.version};
```
