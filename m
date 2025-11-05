From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] toml-test: init at 1.6.0; taplo: add test
Date: Wed, 05 Nov 2025 15:03:06 +0000
Message-ID: <458692.rc2494950141@nixpkgs.nixlore.dev>
In-Reply-To: <458692.patch.74cfe4614562@nixpkgs.nixlore.dev>
References: <458692@nixpkgs.nixlore.dev> <458692.patch.74cfe4614562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458692#discussion_r2494950141
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taplo/package.nix b/pkgs/by-name/ta/taplo/package.nix
> @@ -32,32 +47,58 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +            "invalid/control/multi-cr"
> +            "invalid/control/rawmulti-cr"
> +            "invalid/table/super-twice"
> +          ];
> +        in
> +        runCommand "${finalAttrs.pname}-toml-test"
> +          {
> +            buildInputs = [

```suggestion
            nativeBuildInputs = [
```
