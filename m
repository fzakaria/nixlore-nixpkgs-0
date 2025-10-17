From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dragonflydb: 0.1.0 -> 1.34.2
Date: Fri, 17 Oct 2025 21:11:11 +0000
Message-ID: <452792.rc2441260876@nixpkgs.nixlore.dev>
In-Reply-To: <452792.patch.c3f511b9e678@nixpkgs.nixlore.dev>
References: <452792@nixpkgs.nixlore.dev> <452792.patch.c3f511b9e678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452792#discussion_r2441260876
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragonflydb/package.nix b/pkgs/by-name/dr/dragonflydb/package.nix
> @@ -1,109 +1,275 @@
> [...]
> -  # Needed exactly 5.4.4 for patch to work
> -  lua = fetchurl {
> -    url = "https://github.com/lua/lua/archive/refs/tags/v5.4.4.tar.gz";
> -    hash = "sha256-L/ibvqIqfIuRDWsAb1ukVZ7c9GiiVTfO35mI7ZD2tFA=";
> +  glog-absl = fetchFromGitHub {
> +    owner = "romange";
> +    repo = "glog";
> +    tag = "Absl";

```suggestion
    rev = "a73c809385d17c37030838fe529a9f0713490502";
```
