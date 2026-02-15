From: "majkrzak" <majkrzak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb3: 3.0.1 -> 3.8.3
Date: Sun, 15 Feb 2026 12:09:54 +0000
Message-ID: <488435.rc2809142580@nixpkgs.nixlore.dev>
In-Reply-To: <488435.patch.00929285f039@nixpkgs.nixlore.dev>
References: <488435@nixpkgs.nixlore.dev> <488435.patch.00929285f039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488435#discussion_r2809142580
X-GitHub-Login: majkrzak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/influxdb3/package.nix b/pkgs/by-name/in/influxdb3/package.nix
> @@ -11,7 +11,7 @@
>  }:
>  rustPlatform.buildRustPackage {
>    pname = "influxdb3";
> -  version = "3.0.1";
> +  version = "3.8.0";

```suggestion
  version = "3.8.1";
```
