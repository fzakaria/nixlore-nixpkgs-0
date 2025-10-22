From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 2.18.4 -> 2.19.0
Date: Wed, 22 Oct 2025 13:03:54 +0000
Message-ID: <454533.rc2452028073@nixpkgs.nixlore.dev>
In-Reply-To: <454533.patch.1d5d744033d7@nixpkgs.nixlore.dev>
References: <454533@nixpkgs.nixlore.dev> <454533.patch.1d5d744033d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454533#discussion_r2452028073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-treenode/default.nix b/pkgs/development/python-modules/django-treenode/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "django-treenode";
> +  version = "0.23.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "fabiocaccamo";
> +    repo = "django-treenode";
> +    rev = version;

```suggestion
    tag = version;
```
