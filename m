From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librepods: 0.1.0-unstable-2025-12-07 -> 0.2.0-alpha.2, nixos/librepods: init
Date: Fri, 19 Sep 2025 16:02:55 +0000
Message-ID: <444137.rc2363447244@nixpkgs.nixlore.dev>
In-Reply-To: <444137.patch.5c4a0a541a06@nixpkgs.nixlore.dev>
References: <444137@nixpkgs.nixlore.dev> <444137.patch.5c4a0a541a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444137#discussion_r2363447244
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librepods/package.nix b/pkgs/by-name/li/librepods/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pname = "librepods";
> +  version = "0.1.0-rc.4-unstable-2025-09-02";
> +
> +  src = fetchFromGitHub {
> +    owner = "kavishdevar";
> +    repo = finalAttrs.pname;
> +    rev = "f547cc13c0cb1a021f6ea7b88056b1a54d440ebf";
> +    hash = "sha256-3iqnHuZC16WWYauh/y+CuMkPdqmSNM5huQda7l1tW84=";

```suggestion
    hash = "";
```
will obviously need to be regenerated
