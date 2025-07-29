From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dts-lsp: init at 0.1.5
Date: Tue, 29 Jul 2025 06:58:17 +0000
Message-ID: <429282.rc2238732512@nixpkgs.nixlore.dev>
In-Reply-To: <429282.patch.d9ee2ee84a94@nixpkgs.nixlore.dev>
References: <429282@nixpkgs.nixlore.dev> <429282.patch.d9ee2ee84a94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429282#discussion_r2238732512
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dts-lsp/package.nix b/pkgs/by-name/dt/dts-lsp/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "dts-lsp";
> +  version = "0.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "igor-prusov";
> +    repo = "dts-lsp";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
