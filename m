From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glitchtip: 6.2.0 -> 6.2.6
Date: Fri, 14 Aug 2026 04:04:28 +0000
Message-ID: <552485.rc3780990438@nixpkgs.nixlore.dev>
In-Reply-To: <552485.patch.5ed7a0d4d83c@nixpkgs.nixlore.dev>
References: <552485@nixpkgs.nixlore.dev> <552485.patch.5ed7a0d4d83c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552485#discussion_r3780990438
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glitchtip/django-allauth-async.nix b/pkgs/by-name/gl/glitchtip/django-allauth-async.nix
> @@ -0,0 +1,124 @@
> [...]
> +  pname = "django-allauth-async";
> +  version = "65.16.1.7";
> +  pyproject = true;
> +
> +  src = fetchFromGitLab {
> +    owner = "glitchtip";
> +    repo = "django-allauth-async";
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
