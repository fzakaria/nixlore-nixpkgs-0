From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steel: 0-unstable-2026-02-12 -> 0.8.2
Date: Tue, 24 Mar 2026 16:23:31 +0000
Message-ID: <502866.rc2982808140@nixpkgs.nixlore.dev>
In-Reply-To: <502866.patch.ce55533b716d@nixpkgs.nixlore.dev>
References: <502866@nixpkgs.nixlore.dev> <502866.patch.ce55533b716d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502866#discussion_r2982808140
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steel/package.nix b/pkgs/by-name/st/steel/package.nix
> @@ -17,18 +17,18 @@
> [...]
> +  version = "0.8.2";
>  
>    src = fetchFromGitHub {
>      owner = "mattwparas";
>      repo = "steel";
> -    rev = "e9cb24fe9c6584f4a352c3cb43e7f0bd934e3277";
> -    hash = "sha256-9ZyAPqZNcAP1ObxVxjK+q87ZyKMPzaDno1v7JweU6z4=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
