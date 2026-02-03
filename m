From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubefwd: 1.22.5 -> 1.25.9
Date: Tue, 03 Feb 2026 21:49:16 +0000
Message-ID: <476762.rc2761147787@nixpkgs.nixlore.dev>
In-Reply-To: <476762.patch.b810a812d3c1@nixpkgs.nixlore.dev>
References: <476762@nixpkgs.nixlore.dev> <476762.patch.b810a812d3c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476762#discussion_r2761147787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubefwd/package.nix b/pkgs/by-name/ku/kubefwd/package.nix
> @@ -6,16 +6,18 @@
> [...]
> +  version = "1.25.9";
>  
>    src = fetchFromGitHub {
>      owner = "txn2";
>      repo = "kubefwd";
> -    rev = version;
> -    hash = "sha256-xTd/1h9fW2GbZ2u3RsExbQouRZot9CUDuqNLItRySxM=";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
