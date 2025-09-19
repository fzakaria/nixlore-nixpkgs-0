From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] coq-lsp: init at 0.2.3+8.17
Date: Fri, 19 Sep 2025 09:20:53 +0000
Message-ID: <444262.rc2362289486@nixpkgs.nixlore.dev>
In-Reply-To: <444262.patch.de7810f3cc62@nixpkgs.nixlore.dev>
References: <444262@nixpkgs.nixlore.dev> <444262.patch.de7810f3cc62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444262#discussion_r2362289486
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coq-lsp/package.nix b/pkgs/by-name/co/coq-lsp/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "coq-lsp";
> +  version = "0.2.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "ejgallego";
> +    repo = "coq-lsp";
> +    rev = "0.2.3+8.20";

```suggestion
    tag = "${finalAttrs.version}+8.20";
```
also, why not package the +9.0 version, since that Coq is also available?
