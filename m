From: "MacaylaMarvelous81" <MacaylaMarvelous81@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fire-alpaca: init at 2.16.3
Date: Fri, 03 Jul 2026 05:57:19 +0000
Message-ID: <533820.rc3517772946@nixpkgs.nixlore.dev>
In-Reply-To: <533820.patch.887786d0406e@nixpkgs.nixlore.dev>
References: <533820@nixpkgs.nixlore.dev> <533820.patch.887786d0406e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533820#discussion_r3517772946
X-GitHub-Login: MacaylaMarvelous81
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fire-alpaca/update.sh b/pkgs/by-name/fi/fire-alpaca/update.sh
> @@ -0,0 +1,53 @@
> [...]
> +archive_url=https://web.archive.org/save
> +timestamp=
> +
> +for platform in x86_64-linux aarch64-darwin; do
> +  case "$platform" in
> +  x86_64-linux) suffix=linux ;;
> +  aarch64-darwin) suffix=mac ;;
> +  esac

```suggestion
for suffix in linux mac; do
```

It looks like the `platform` identifiers are specified here only to immediately be transformed into `suffix` and not used again?
