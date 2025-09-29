From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-mysqld-exporter: 0.17.2 -> 0.18.0
Date: Mon, 29 Sep 2025 13:56:55 +0000
Message-ID: <447176.rc2388090342@nixpkgs.nixlore.dev>
In-Reply-To: <447176.patch.ae968b82ac31@nixpkgs.nixlore.dev>
References: <447176@nixpkgs.nixlore.dev> <447176.patch.ae968b82ac31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447176#discussion_r2388090342
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/mysqld-exporter.nix b/pkgs/servers/monitoring/prometheus/mysqld-exporter.nix
> @@ -6,16 +6,16 @@
> [...]
> +  version = "0.18.0";
>  
>    src = fetchFromGitHub {
>      owner = "prometheus";
>      repo = "mysqld_exporter";
>      rev = "v${version}";
> -    sha256 = "sha256-vkbjOWVV79fDBdCa6/ueY9QhPDkFCApR/EZn20SYHYU=";
> +    sha256 = "sha256-uHr9hVjnQx1DIr7ByaqgmR4YOvCYo49+b+Ikh+Vlh+o=";

```suggestion
    hash = "sha256-uHr9hVjnQx1DIr7ByaqgmR4YOvCYo49+b+Ikh+Vlh+o=";
```
