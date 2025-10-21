From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init dependencies
Date: Tue, 21 Oct 2025 15:59:48 +0000
Message-ID: <453976.rc2448874923@nixpkgs.nixlore.dev>
In-Reply-To: <453976.patch.30aa29b3c110@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev> <453976.patch.30aa29b3c110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976#discussion_r2448874923
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-cache-memoize/default.nix b/pkgs/development/python-modules/django-cache-memoize/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pname = "django-cache-memoize";
> +  version = "0.2.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "peterbe";
> +    repo = "django-cache-memoize";
> +    rev = "9a0dc28315b9bd2848973d38b6f63a400a0e0526";

```suggestion
    # no tags: https://github.com/peterbe/django-cache-memoize/issues/60
    rev = "9a0dc28315b9bd2848973d38b6f63a400a0e0526";
```
