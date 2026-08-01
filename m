From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installIconsHook: init
Date: Sat, 01 Aug 2026 04:14:25 +0000
Message-ID: <527753.rc3694585235@nixpkgs.nixlore.dev>
In-Reply-To: <527753.patch.0d78c137dccc@nixpkgs.nixlore.dev>
References: <527753@nixpkgs.nixlore.dev> <527753.patch.0d78c137dccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527753#discussion_r3694585235
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installIconsHook/icon-install-hook.sh b/pkgs/by-name/in/installIconsHook/icon-install-hook.sh
> @@ -0,0 +1,342 @@
> [...]
> +          >&2 echo "installIconsHook: ERROR: '${foundIcons["$key"]}' is not a '$correctMime'" 2>&1
> +          exit 1
> +        fi
> +        ;;
> +      *)
> +        local correctMime="image/png"
> +
> +        if [[ "$mimeType" == *"$correctMime"* ]]; then

Same as above.

```suggestion
        if [[ "$mimeType" == "$correctMime" ]]; then
```
