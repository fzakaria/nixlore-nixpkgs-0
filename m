From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defmt-print: init at 1.1.0
Date: Wed, 19 Aug 2026 13:35:08 +0000
Message-ID: <552394.rc3813443322@nixpkgs.nixlore.dev>
In-Reply-To: <552394.patch.4921036eb516@nixpkgs.nixlore.dev>
References: <552394@nixpkgs.nixlore.dev> <552394.patch.4921036eb516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552394#discussion_r3813443322
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/defmt-print/package.nix b/pkgs/by-name/de/defmt-print/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "defmt-print";
> +  version = "1.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "knurling-rs";
> +    repo = "defmt";
> +    rev = "defmt-v${finalAttrs.version}";

```suggestion
    tag = "defmt-v${finalAttrs.version}";
```
