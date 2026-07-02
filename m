From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyprojectVersionPatchHook: init
Date: Thu, 02 Jul 2026 22:50:41 +0000
Message-ID: <537886.rc3516491462@nixpkgs.nixlore.dev>
In-Reply-To: <537886.rc3516419130@nixpkgs.nixlore.dev>
References: <537886@nixpkgs.nixlore.dev> <537886.rc3516419130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537886#discussion_r3516491462
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pyproject-version-patch-hook.sh b/pkgs/development/interpreters/python/hooks/pyproject-version-patch-hook.sh
> @@ -0,0 +1,50 @@
> [...]
> +    except NonExistentKey:
> +        continue
> +else:
> +    print('No patchable version specification found in pyproject.toml.')
> +with open('pyproject.toml', 'w') as f:
> +    dump(pyproject, f)
> +EOM
> +)

You're right, this got way too long.
