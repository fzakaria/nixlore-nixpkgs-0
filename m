From: "Samuel-Martineau" <Samuel-Martineau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Janet: Prototype setup hooks and bundles
Date: Fri, 10 Jul 2026 05:13:37 +0000
Message-ID: <540208.rc3556515145@nixpkgs.nixlore.dev>
In-Reply-To: <540208.rc3556506499@nixpkgs.nixlore.dev>
References: <540208@nixpkgs.nixlore.dev> <540208.rc3556506499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540208#discussion_r3556515145
X-GitHub-Login: Samuel-Martineau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/janet/hooks/bundle-install-hook.sh b/pkgs/development/interpreters/janet/hooks/bundle-install-hook.sh
> @@ -0,0 +1,38 @@
> [...]
> +
> +    if [ -d "$target/bin" ]; then
> +        ln -s $target/bin $out
> +    fi
> +
> +    if [ -d "$target/man" ]; then
> +        ln -s $target/man $out
> +    fi

Nixpkgs has a hook to correct this afaik.
