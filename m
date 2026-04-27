From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Mon, 27 Apr 2026 06:49:01 +0000
Message-ID: <509697.rc3145355738@nixpkgs.nixlore.dev>
In-Reply-To: <509697.patch.8cc707845c86@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev> <509697.patch.8cc707845c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#discussion_r3145355738
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/get-env.sh b/pkgs/stdenv/get-env.sh
> @@ -0,0 +1,295 @@
> [...]
> +            printf '"type": "unknown"'
> +        fi
> +
> +        printf "}"
> +    done < <(printf "%s\n" "$__vars")
> +    printf '\n  }'
> +
> +    if [ -e "$NIX_ATTRS_SH_FILE" ]; then

This seems to be completely broken even in the current implementation, I'll try to figure out why.
