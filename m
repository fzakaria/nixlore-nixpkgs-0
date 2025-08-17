From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] radicle-desktop: init at unstable-2025-08-15
Date: Sun, 17 Aug 2025 15:04:10 +0000
Message-ID: <434069.rc2280915074@nixpkgs.nixlore.dev>
In-Reply-To: <434069.patch.eddddd63c9da@nixpkgs.nixlore.dev>
References: <434069@nixpkgs.nixlore.dev> <434069.patch.eddddd63c9da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434069#discussion_r2280915074
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-desktop/package.nix b/pkgs/by-name/ra/radicle-desktop/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "radicle-desktop";
> +  version = "0.8.0";
> +
> +  src = fetchgit {
> +    url = "https://seed.radicle.xyz/z4D5UCArafTzTQpDZNQRuqswh3ury.git";
> +    rev = "aeb405aaf53b56a426ab8d68c7f89b8953683224";
> +    hash = "sha256-+Vxw04/+a48DcdXOFG3o/gk8YGwITWEZWhkIJMOfZRA="; # update this one too

Just update the hash, and squash the change
```suggestion
    hash = "sha256-DdjmE4Jgf1oGqJpVF7piBtCjt07pb7er1ZaFaVYr+wY=";
```
