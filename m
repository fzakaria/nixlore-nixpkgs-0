From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: 0.4.5 -> 0.10.2
Date: Tue, 13 Oct 2026 00:25:59 +0000
Message-ID: <535812.rc4253519538@nixpkgs.nixlore.dev>
In-Reply-To: <535812.patch.bc8c48e1bc41@nixpkgs.nixlore.dev>
References: <535812@nixpkgs.nixlore.dev> <535812.patch.bc8c48e1bc41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535812#discussion_r4253519538
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -76,29 +52,23 @@ in
>  
>  python3Packages.buildPythonApplication (finalAttrs: {
>    pname = "pince";
> -  version = "0.4.5";
> +  version = "0.10";

```suggestion
  version = "0.10.2";
```
