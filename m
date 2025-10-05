From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: revert removal and update to latest version
Date: Sun, 05 Oct 2025 15:03:24 +0000
Message-ID: <444821.rc2404525181@nixpkgs.nixlore.dev>
In-Reply-To: <444821.patch.58d045414a13@nixpkgs.nixlore.dev>
References: <444821@nixpkgs.nixlore.dev> <444821.patch.58d045414a13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444821#discussion_r2404525181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckstation/package.nix b/pkgs/by-name/du/duckstation/package.nix
> @@ -0,0 +1,339 @@
> [...]
> +      pname = "chtdb-duckstation";
> +      version = "0-unstable-${pkgSources.chtdb.date}";
> +
> +      src = fetchFromGitHub {
> +        owner = "duckstation";
> +        repo = "chtdb";
> +        rev = pkgSources.chtdb.rev;
> +        hash = pkgSources.chtdb.hash;

```suggestion
        inherit (pkgSources.chtdb) rev hash;
```
