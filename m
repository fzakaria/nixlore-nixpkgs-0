From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] droast: init at 1.8.0
Date: Sat, 25 Jul 2026 05:43:10 +0000
Message-ID: <545343.rc3649567582@nixpkgs.nixlore.dev>
In-Reply-To: <545343.patch.c412d4c4a674@nixpkgs.nixlore.dev>
References: <545343@nixpkgs.nixlore.dev> <545343.patch.c412d4c4a674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545343#discussion_r3649567582
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/droast/package.nix b/pkgs/by-name/dr/droast/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "droast";
> +  version = "1.4.10";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "immanuwell";
> +    repo = "dockerfile-roast";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
