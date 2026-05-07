From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Thu, 07 May 2026 16:01:56 +0000
Message-ID: <514876.rc3202881770@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.1dba638e858f@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.1dba638e858f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3202881770
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frobby/package.nix b/pkgs/by-name/fr/frobby/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  version = "0.9.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "Macaulay2";
> +    repo = "frobby";
> +    # dev branch with some nix fixes
> +    rev = "08ee1fda0974a30be116a4b9b3ef75f5c422e913";
> +    hash = "sha256-wFsD03+j530PYueVN2sxBs8AyMZU47vLs6ytN6HyO2I";

```suggestion
  version = "0.9.8";

  src = fetchFromGitHub {
    owner = "Macaulay2";
    repo = "frobby";
    rev = "v${finalAttrs.version}";
    hash = "sha256-aCNh73OAN7WT1xJWz8/v4wG3jwdIrAiKf0l6vya5QzU=";
  };
```
It looks like this commit is included in the latest release!
