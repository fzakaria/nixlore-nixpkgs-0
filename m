From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gbenchmark: 1.9.4 -> 1.9.5
Date: Tue, 28 Apr 2026 23:00:45 +0000
Message-ID: <513146.rc3157712413@nixpkgs.nixlore.dev>
In-Reply-To: <513146.patch.986ea4894558@nixpkgs.nixlore.dev>
References: <513146@nixpkgs.nixlore.dev> <513146.patch.986ea4894558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513146#discussion_r3157712413
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gb/gbenchmark/package.nix b/pkgs/by-name/gb/gbenchmark/package.nix
> @@ -6,17 +6,18 @@
> [...]
>    pname = "gbenchmark";
> -  version = "1.9.4";
> +  version = "1.9.5";
>  
>    src = fetchFromGitHub {
>      owner = "google";
>      repo = "benchmark";
>      rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
