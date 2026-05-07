From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Thu, 07 May 2026 16:39:57 +0000
Message-ID: <514876.rc3203123556@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.e3cdda3f3fdd@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.e3cdda3f3fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3203123556
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mathicgb/package.nix b/pkgs/by-name/ma/mathicgb/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  pname = "mathicgb";
> +  version = "1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "Macaulay2";
> +    repo = "mathicgb";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-Q5eic2O9V+Nc6KlpjAoQU2uUcKA3C4yh0y5SFCn3pxU=";

```suggestion
  version = "1.3";

  src = fetchFromGitHub {
    owner = "Macaulay2";
    repo = "mathicgb";
    rev = "v${finalAttrs.version}";
    hash = "sha256-zcHaYzznvbBkfeFXNxIxy9qlyD0esOvwUIOuEli4rwc=";
```
It looks like `1.3` just got released.
