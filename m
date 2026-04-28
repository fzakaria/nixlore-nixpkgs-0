From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goose-cli: 1.28.0 -> 1.47.0; goose-desktop: init at 1.47.0
Date: Tue, 28 Apr 2026 23:13:48 +0000
Message-ID: <511735.rc3157761741@nixpkgs.nixlore.dev>
In-Reply-To: <511735@nixpkgs.nixlore.dev>
References: <511735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511735#discussion_r3157761741
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goose-cli/update/update.sh b/pkgs/by-name/go/goose-cli/update/update.sh
> @@ -0,0 +1,322 @@
> [...]
> +    raise SystemExit("unable to find version")
> +print(match.group(1))
> +PY
> +}
> +
> +get_v8_version() {
> +  curl -fsSL \
> +    -H 'User-Agent: nixpkgs goose-cli updater' \

```suggestion
```
We really do not need a custom user agent to run this script a few times a day.
