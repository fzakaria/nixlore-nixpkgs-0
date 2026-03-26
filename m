From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixtamal:_1.1.4_=E2=86=92_1.1.5;_multi-output_d?= =?utf-8?q?erivation?=
Date: Thu, 26 Mar 2026 06:20:58 +0000
Message-ID: <501660.rc2992738518@nixpkgs.nixlore.dev>
In-Reply-To: <501660.patch.ed3eda7c718f@nixpkgs.nixlore.dev>
References: <501660@nixpkgs.nixlore.dev> <501660.patch.ed3eda7c718f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501660#discussion_r2992738518
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixtamal/package.nix b/pkgs/by-name/ni/nixtamal/package.nix
> @@ -120,6 +142,7 @@ ocamlPackages.buildDunePackage (finalAttrs: {
>  
>        • Automate the manual work of input pinning, allowing to lock & refresh inputs
>        • Declaritive KDL manifest file over imperative CLI flags

nit (I assume this typo is copied from somewhere else):


```suggestion
      • Declarative KDL manifest file over imperative CLI flags
```
