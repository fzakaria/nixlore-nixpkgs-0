From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidekeeper-cli: init at v2026.5.17.4
Date: Sat, 23 May 2026 21:13:02 +0000
Message-ID: <522094.rc3293488925@nixpkgs.nixlore.dev>
In-Reply-To: <522094.patch.13ab06516b4f@nixpkgs.nixlore.dev>
References: <522094@nixpkgs.nixlore.dev> <522094.patch.13ab06516b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522094#discussion_r3293488925
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tidekeeper-cli/package.nix b/pkgs/by-name/ti/tidekeeper-cli/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "OpenNerdz";
> +    repo = "tidekeeper-cli";
> +    rev = "v2026.5.16.7";
> +    hash = "sha256-OXKnsIkQwJKSPSldUpR1q+iXbDVp8u5eb6I4BruSxPg=";
> +  };
> +  sourceRoot = "./source/TIDALDL-PY/";

```suggestion
  sourceRoot = "${finalAttrs.src.name}/TIDALDL-PY";
```

This directory name may change when `src` is changed / overridden.
