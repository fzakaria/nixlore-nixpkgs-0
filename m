From: "thtrf" <thtrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] add jalbum 37.7
Date: Sun, 20 Jul 2025 12:05:57 +0000
Message-ID: <426724.rc2217783564@nixpkgs.nixlore.dev>
In-Reply-To: <426724.patch.dfbb69571204@nixpkgs.nixlore.dev>
References: <426724@nixpkgs.nixlore.dev> <426724.patch.dfbb69571204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426724#discussion_r2217783564
X-GitHub-Login: thtrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jalbum/package.nix b/pkgs/by-name/ja/jalbum/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +in
> +stdenv.mkDerivation rec {
> +  pname = "jalbum";
> +  version = "37.7";
> +
> +  src = fetchzip {
> +    url = "https://download.jalbum.net/download/${version}/jAlbum.zip";
> +    sha256 = "QGy8agZ88Q0npcodnP6S/BF4lQEGbUMlQa8v7T2kNWU=";

```suggestion
    hash = "sha256-kQTBd7WkR6cgUl4Gke9ZcHBtizNS4uYCFaqexpRjLZE=";
```
