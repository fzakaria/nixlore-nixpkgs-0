From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loadwatch: 1.1-4-g868bd29 -> 1.1-unstable-2026-05-04
Date: Mon, 04 May 2026 17:24:11 +0000
Message-ID: <516512.rc3183260665@nixpkgs.nixlore.dev>
In-Reply-To: <516512.patch.c08c337fa7de@nixpkgs.nixlore.dev>
References: <516512@nixpkgs.nixlore.dev> <516512.patch.c08c337fa7de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516512#discussion_r3183260665
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/loadwatch/package.nix b/pkgs/by-name/lo/loadwatch/package.nix
> @@ -6,12 +6,12 @@
> [...]
> +  version = "1.1-5-gf79b9cf";
>  
>    src = fetchFromSourcehut {
>      owner = "~woffs";
>      repo = "loadwatch";
> -    hash = "sha256-/4kfGdpYJWQyb7mRaVUpyQQC5VP96bDsBDfM3XhcJXw=";
> +    hash = "sha256-CNf3NpTbTfFQDg0G/I7ydH7ML4YNd8TlvPv8+RVa/sI=";
>      rev = finalAttrs.version;

```suggestion
    rev = "f79b9cfad44a9f24aaab69cfad85a9ea14252b79";
    hash = "sha256-CNf3NpTbTfFQDg0G/I7ydH7ML4YNd8TlvPv8+RVa/sI=";
```

This is probably also less likely to break if we're using long commit hashes.
