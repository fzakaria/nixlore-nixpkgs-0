From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write{,-bin}: update, add update script, and refactor
Date: Wed, 29 Oct 2025 00:04:38 +0000
Message-ID: <437318.rc2471397095@nixpkgs.nixlore.dev>
In-Reply-To: <437318.patch.c474db56e980@nixpkgs.nixlore.dev>
References: <437318@nixpkgs.nixlore.dev> <437318.patch.c474db56e980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437318#discussion_r2471397095
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/styluslabs-write-bin/update.sh b/pkgs/by-name/st/styluslabs-write-bin/update.sh
> @@ -0,0 +1,63 @@
> [...]
> +  if [[ -n "${GITHUB_TOKEN:-}" ]]; then
> +    token_header=(-H "Authorization: Bearer $GITHUB_TOKEN")
> +  fi
> +  curl -sSf "${token_header[@]}" "$GITHUB_API$path"
> +}
> +
> +old_version=$(package_attr version)
> +old_url=$(package_attr src.url)

```suggestion
```
