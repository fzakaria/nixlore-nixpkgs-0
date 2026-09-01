From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: 26.8.1 -> 26.9.0
Date: Tue, 01 Sep 2026 15:06:18 +0000
Message-ID: <558747.rc3905487994@nixpkgs.nixlore.dev>
In-Reply-To: <558747.patch.cb5e84a95950@nixpkgs.nixlore.dev>
References: <558747@nixpkgs.nixlore.dev> <558747.patch.cb5e84a95950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558747#discussion_r3905487994
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -15,22 +15,22 @@
> [...]
> +  version = "26.9.0";
>    src = fetchFromGitHub {
>      name = "actualbudget-actual-source";
>      owner = "actualbudget";
>      repo = "actual";
>      tag = "v${version}";
> -    hash = "sha256-xOvcp4B3yz+v/XAx4wVQ5PgBia6z/7SWRGkFDlcc6J0=";
> +    hash = "sha256-OjGfmWICbPkrAd5SWqTLCxCcfZdYnRAUySDR47c3zIg=";

```suggestion
    hash = "sha256-dUuCLG3u3Wg5/IRF24JuZ/ysdWva1Du3tiZfUwyFA54=";
```

Hashes generated on MacOS are wrong due to its case insensitive filesystem.

https://github.com/actualbudget/actual/tree/master/packages/component-library/src/Themes
https://github.com/actualbudget/actual/tree/master/packages/component-library/src/themes
