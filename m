From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Mon, 20 Jul 2026 16:54:18 +0000
Message-ID: <509697.rc3616010138@nixpkgs.nixlore.dev>
In-Reply-To: <509697.rc3145355738@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev> <509697.rc3145355738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#discussion_r3616010138
X-GitHub-Login: roberth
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

Did you find anything?
