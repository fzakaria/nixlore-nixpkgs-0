From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: add support for `npm-shrinkwrap.json`
Date: Mon, 22 Sep 2025 12:39:05 +0000
Message-ID: <443832.rc2368153505@nixpkgs.nixlore.dev>
In-Reply-To: <443832.patch.3ef36b4fd0a2@nixpkgs.nixlore.dev>
References: <443832@nixpkgs.nixlore.dev> <443832.patch.3ef36b4fd0a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443832#discussion_r2368153505
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
> @@ -1,5 +1,13 @@
> [...]
> +ifFileExists() {
> +  if [ -e "$1" ]; then
> +    echo "$1"
> +  else
> +    echo "$2"
> +  fi
> +}
> +

Naturally, with the implementation below:

```suggestion
```
