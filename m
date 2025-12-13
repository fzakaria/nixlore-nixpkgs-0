From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fosrl-newt: 1.5.2 -> 1.7.0, modernize
Date: Sat, 13 Dec 2025 09:22:05 +0000
Message-ID: <470284.rc2616193501@nixpkgs.nixlore.dev>
In-Reply-To: <470284.patch.c0a6aaf0640a@nixpkgs.nixlore.dev>
References: <470284@nixpkgs.nixlore.dev> <470284.patch.c0a6aaf0640a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470284#discussion_r2616193501
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-newt/package.nix b/pkgs/by-name/fo/fosrl-newt/package.nix
> @@ -3,37 +3,36 @@
> [...]
> +  vendorHash = "sha256-5Xr6mwPtsqEliKeKv2rhhp6JC7u3coP4nnhIxGMqccU=";
>  
>    nativeInstallCheckInputs = [ versionCheckHook ];
>  
>    ldflags = [
>      "-s"
>      "-w"
> +    "-X main.newtVersion=${version}"

```suggestion
    "-X=main.newtVersion=${version}"
```
