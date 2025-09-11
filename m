From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmrig-cuda{,-mo}: init at 6.22.1{,-mo1}
Date: Thu, 11 Sep 2025 06:11:59 +0000
Message-ID: <441494.rc2338764420@nixpkgs.nixlore.dev>
In-Reply-To: <441494.patch.99d4c189314a@nixpkgs.nixlore.dev>
References: <441494@nixpkgs.nixlore.dev> <441494.patch.99d4c189314a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441494#discussion_r2338764420
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmrig-cuda-mo/package.nix b/pkgs/by-name/xm/xmrig-cuda-mo/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +xmrig-cuda.overrideAttrs (oldAttrs: rec {
> +  pname = "xmrig-mo-cuda";
> +  version = "6.22.1-mo1";
> +
> +  src = fetchFromGitHub {
> +    owner = "MoneroOcean";
> +    repo = "xmrig-cuda";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
