From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-music: workaround of release circle
Date: Sat, 13 Sep 2025 22:37:01 +0000
Message-ID: <438943.rc2346993790@nixpkgs.nixlore.dev>
In-Reply-To: <438943.patch.648f1f96489c@nixpkgs.nixlore.dev>
References: <438943@nixpkgs.nixlore.dev> <438943.patch.648f1f96489c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438943#discussion_r2346993790
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandex-music/update.sh b/pkgs/by-name/ya/yandex-music/update.sh
> @@ -8,6 +8,7 @@ REPO="yandex-music-linux"
>  URL="https://api.github.com/repos/$OWNER/$REPO"
>  RAW="https://raw.githubusercontent.com/$OWNER/$REPO"
>  
> +pname="yandex-music"

pname has a semantically different meaning

```suggestion
attrname="yandex-music"
```
