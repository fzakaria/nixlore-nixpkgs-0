From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: 0.4.31 -> 0.5.0, add update script
Date: Sun, 22 Mar 2026 18:22:51 +0000
Message-ID: <495854.rc2971877915@nixpkgs.nixlore.dev>
In-Reply-To: <495854.patch.159aee742f0b@nixpkgs.nixlore.dev>
References: <495854@nixpkgs.nixlore.dev> <495854.patch.159aee742f0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495854#discussion_r2971877915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrct2/update.sh b/pkgs/by-name/op/openrct2/update.sh
> @@ -0,0 +1,74 @@
> [...]
> +    echo "$asset hash unchanged."
> +  fi
> +done
> +
> +echo "Updating $package from $current_version to $latest_version ..."
> +update-source-version "$package" "$latest_version"
> +
> +echo "Updated $package: $current_version -> $latest_version"

```suggestion
```
