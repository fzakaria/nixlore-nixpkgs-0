From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gharial: init at 0.2.1
Date: Sun, 14 Jun 2026 11:05:50 +0000
Message-ID: <525676.rc3409431670@nixpkgs.nixlore.dev>
In-Reply-To: <525676.patch.03b7aacfcee1@nixpkgs.nixlore.dev>
References: <525676@nixpkgs.nixlore.dev> <525676.patch.03b7aacfcee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525676#discussion_r3409431670
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gharial/package.nix b/pkgs/by-name/gh/gharial/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "gharial";
> +  version = "0.2.1";
> +  __structuredAttrs = true;
> +  src = fetchFromGitHub {
> +    owner = "gusahlg";
> +    repo = "gharial";
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
