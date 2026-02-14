From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stestrCheckHook: init
Date: Sat, 14 Feb 2026 08:51:41 +0000
Message-ID: <489221.rc2807248290@nixpkgs.nixlore.dev>
In-Reply-To: <489221.rc2805952659@nixpkgs.nixlore.dev>
References: <489221@nixpkgs.nixlore.dev> <489221.rc2805952659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489221#discussion_r2807248290
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/stestr-check-hook.sh b/pkgs/development/interpreters/python/hooks/stestr-check-hook.sh
> @@ -0,0 +1,29 @@
> [...]
> +    runHook preCheck
> +
> +    # Compose arguments
> +    local -a flagsArray=()
> +
> +    if [[ -n "${disabledTests[*]-}" ]]; then
> +        echo 'test' "${disabledTests[@]}"
> +        echo "$(concatStringsSep "|" disabledTests)"

Nop ! That is a big fail !
