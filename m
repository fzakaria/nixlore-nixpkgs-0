From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nora caching proxy
Date: Sat, 10 Oct 2026 19:51:05 +0000
Message-ID: <572563.rc4238986587@nixpkgs.nixlore.dev>
In-Reply-To: <572563.patch.9dd64d60bffd@nixpkgs.nixlore.dev>
References: <572563@nixpkgs.nixlore.dev> <572563.patch.9dd64d60bffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572563#discussion_r4238986587
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nora/package.nix b/pkgs/by-name/no/nora/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  inherit pname version;
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "getnora-io";
> +    repo = pname;

```suggestion
    repo = "nora";
```
Please inline pname everywhere it's referenced.
