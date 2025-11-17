From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] animeko: reinit at 5.2.0
Date: Mon, 17 Nov 2025 13:15:50 +0000
Message-ID: <462560.rc2534030649@nixpkgs.nixlore.dev>
In-Reply-To: <462560.patch.c6d27a543714@nixpkgs.nixlore.dev>
References: <462560@nixpkgs.nixlore.dev> <462560.patch.c6d27a543714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462560#discussion_r2534030649
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animeko/package.nix b/pkgs/by-name/an/animeko/package.nix
> @@ -0,0 +1,293 @@
> [...]
> +      ''
> +    else
> +      ''''
> +  )
> +  + ''
> +    echo "ani.sentry.dsn=https://e548a2f9a8d7dbf1785da0b1a90e1595@o4508788947615744.ingest.us.sentry.io/4508788953448448" >> local.properties
> +    echo "ani.analytics.server=https://us.i.posthog.com" >> local.properties
> +    echo "ani.analytics.key=phc_7uXkMsKVXfFP9ERNbTT5lAHjVLYAskiRiakjxLROrHw" >> local.properties

```suggestion
```
Do not add these items that do not appear in the upstream repository.
