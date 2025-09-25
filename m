From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Some CMake v4 fixes
Date: Thu, 25 Sep 2025 15:58:05 +0000
Message-ID: <444660.rc2379636210@nixpkgs.nixlore.dev>
In-Reply-To: <444660.patch.53e209515d73@nixpkgs.nixlore.dev>
References: <444660@nixpkgs.nixlore.dev> <444660.patch.53e209515d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444660#discussion_r2379636210
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hpipm/package.nix b/pkgs/by-name/hp/hpipm/package.nix
> @@ -10,13 +10,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "giaf";
>      repo = "hpipm";
> -    rev = "3ab7d6059d9d7da31ec9ff6a8ca84fd8ec5ab5e2";
> -    hash = "sha256-TRNHjW2/YDfGJHTG9sy2nmHyk6+HlBGIabPm87TETE8=";
> +    rev = "00c2a084e059e2e1b79877f668e282d0c4282110";
> +    hash = "sha256-Lg7po7xTs9jc8FiYFMbNFJooTjOpzBFiyd5f+TPMWQA=";

```suggestion
    rev = "8f3a2d00f6d1bd7101fb651391fba79377915288";
    hash = "...";
```

https://github.com/giaf/hpipm/commit/8f3a2d00f6d1bd7101fb651391fba79377915288

Upstream pushed a commit bumping cmake minimum 3.10. This is preferable, as cmake 3.5 - 3.9 is still deprecated. We don't want to do all this theater again in a few weeks.
