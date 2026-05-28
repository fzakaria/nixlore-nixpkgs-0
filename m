From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vi-mongo: 0.1.30 -> 0.2.2
Date: Thu, 28 May 2026 15:14:54 +0000
Message-ID: <522905.rc3318808423@nixpkgs.nixlore.dev>
In-Reply-To: <522905.patch.189afba2569f@nixpkgs.nixlore.dev>
References: <522905@nixpkgs.nixlore.dev> <522905.patch.189afba2569f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522905#discussion_r3318808423
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vi-mongo/package.nix b/pkgs/by-name/vi/vi-mongo/package.nix
> @@ -2,29 +2,31 @@
> [...]
>    };
>  
> -  vendorHash = "sha256-QoYjNzWWNrEDS4Xq1NF77iqX5WTNxnVV1UJiYq2slhw=";
> +  vendorHash = "sha256-CuFoH6crS6BOsSj2hNGw7loi4RixHbyJGySfxglUUmg=";
>  
>    ldflags = [
>      "-s"
>      "-w"

```suggestion
```
-w is redundant: https://tip.golang.org/doc/go1.22#linker
