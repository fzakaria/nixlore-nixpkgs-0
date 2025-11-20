From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 2.4.2 -> 2.4.3
Date: Thu, 20 Nov 2025 05:04:03 +0000
Message-ID: <461294.rc2544345254@nixpkgs.nixlore.dev>
In-Reply-To: <461294.patch.b806c19e5560@nixpkgs.nixlore.dev>
References: <461294@nixpkgs.nixlore.dev> <461294.patch.b806c19e5560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461294#discussion_r2544345254
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/service.nix b/pkgs/by-name/cl/clash-verge-rev/service.nix
> @@ -1,47 +1,43 @@
> [...]
> +  buildFeatures = [
> +    "standalone"
>    ];
>  
> -  nativeBuildInputs = [
> -    pkg-config
> +  nativeCheckInputs = [
> +    procps # needed for tests

```suggestion
    procps
```
