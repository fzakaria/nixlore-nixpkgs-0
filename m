From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inventree: Init at 1.2.6
Date: Mon, 18 May 2026 12:06:39 +0000
Message-ID: <506315.rc3258729162@nixpkgs.nixlore.dev>
In-Reply-To: <506315.rc3256685941@nixpkgs.nixlore.dev>
References: <506315@nixpkgs.nixlore.dev> <506315.rc3256685941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506315#discussion_r3258729162
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
> @@ -0,0 +1,308 @@
> [...]
> +    export INVENTREE_PLUGINS_ENABLED=true
> +    export INVENTREE_PLUGIN_TESTING=true
> +    export INVENTREE_PLUGIN_TESTING_SETUP=true
> +
> +    pushd src/backend/InvenTree &>/dev/null
> +    ${python3.interpreter} ./manage.py check
> +    ${python3.interpreter} ./manage.py migrate
> +    ${python3.interpreter} ./manage.py compilemessages

Exactly. And what's the point of that?
