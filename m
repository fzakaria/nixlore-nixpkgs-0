From: "Holiu618" <Holiu618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postman: 11.94.0 -> 12.20.1
Date: Tue, 14 Jul 2026 12:35:45 +0000
Message-ID: <541536.rc3578980152@nixpkgs.nixlore.dev>
In-Reply-To: <541536.patch.532714f7cf10@nixpkgs.nixlore.dev>
References: <541536@nixpkgs.nixlore.dev> <541536.patch.532714f7cf10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541536#discussion_r3578980152
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postman/package.nix b/pkgs/by-name/po/postman/package.nix
> @@ -27,10 +27,10 @@ let
> [...]
>        url = "https://dl.pstmn.io/download/version/${version}/${system}";
>        hash = selectSystem {
> -        aarch64-darwin = "sha256-rZLqbcX5ZRNeDUyEWcsLWMr3KXsnXRKBRmLZKMH9gIs=";
> -        aarch64-linux = "sha256-sMJohqgY8DrC7DLgU9AQofLWMhebznAJSLFe5D65c4M=";
> -        x86_64-darwin = "sha256-Bit/M3Z+3bJsGSWdCDp9xK9RnxH6bptI0eMqt28dwHQ=";
> -        x86_64-linux = "sha256-PsTFM5UwX104G8YIwAy1OY4EgNhspupkPJ53y3qwGUc=";
> +        aarch64-darwin = "sha256-3k8Mu4B0JYqw32Kv+SEdl9LcNg+Qc3ER5fvnYfqOo3U=";
> +        aarch64-linux = "sha256-+IvWH2SWn+4rwccMwhlDX0gBGDaMiCBcpRt9q/ffFn8=";

Here are the corrected hashes.
```suggestion
        aarch64-darwin = "sha256-YCpYj7ofpe5QPvUz/kS71aUeKmFe+A4IBrFenNYW02M=";
        aarch64-linux = "sha256-pwexpZwWrzIFSpJnccJsjYI3ADx8uWYMtzdjo2+VQ4w=";
