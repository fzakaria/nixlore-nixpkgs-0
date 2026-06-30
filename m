From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luxtorpeda: init at 76.2.0
Date: Tue, 30 Jun 2026 06:22:20 +0000
Message-ID: <504250.rc3496585857@nixpkgs.nixlore.dev>
In-Reply-To: <504250.patch.3eb9e43f6711@nixpkgs.nixlore.dev>
References: <504250@nixpkgs.nixlore.dev> <504250.patch.3eb9e43f6711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504250#discussion_r3496585857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luxtorpeda/package.nix b/pkgs/by-name/lu/luxtorpeda/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    repo="https://api.github.com/repos/luxtorpeda-dev/luxtorpeda/releases"
> +    version="$(curl -sL ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "$repo" | jq 'map(select(.prerelease == false)) | .[0].tag_name' --raw-output | sed 's/^v//')"
> +    update-source-version luxtorpeda "$version"
> +  '';
> +
> +  meta = {
> +    description = "Steam Play compatibility tool to run games using native Linux engines (for use with programs.steam.extraCompatPackages)";
> +    homepage = "https://github.com/luxtorpeda-dev/luxtorpeda";

```suggestion
    homepage = "https://luxtorpeda.org";
    downloadPage = "https://codeberg.org/luxtorpeda/luxtorpeda";
```
