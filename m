From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cxxmatrix: init at 0-unstable-2024-06-17
Date: Wed, 16 Jul 2025 16:53:39 +0000
Message-ID: <425836.rc2210967254@nixpkgs.nixlore.dev>
In-Reply-To: <425836.patch.93f3f912bf07@nixpkgs.nixlore.dev>
References: <425836@nixpkgs.nixlore.dev> <425836.patch.93f3f912bf07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425836#discussion_r2210967254
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cx/cxxmatrix/package.nix b/pkgs/by-name/cx/cxxmatrix/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pname = "cxxmatrix";
> +  version = "c8d4ecfb8b6c22bb93f3e10a9d203209ba193591"; 
> +
> +  src = fetchFromGitHub {
> +    owner = "akinomyoga";
> +    repo = "cxxmatrix";
> +    rev = "c8d4ecfb8b6c22bb93f3e10a9d203209ba193591"; 
> +    sha256 = "sha256-5f0frZc5okqBhSU5wuv33DflvK9enBjmTSaUviaAFGo=";

```suggestion
    hash = "sha256-5f0frZc5okqBhSU5wuv33DflvK9enBjmTSaUviaAFGo="; 
```
