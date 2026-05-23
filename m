From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hot-resize: 0.1.6 -> 0.1.7
Date: Sat, 23 May 2026 08:19:19 +0000
Message-ID: <522659.rc3292435023@nixpkgs.nixlore.dev>
In-Reply-To: <522659.patch.8fb728225955@nixpkgs.nixlore.dev>
References: <522659@nixpkgs.nixlore.dev> <522659.patch.8fb728225955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522659#discussion_r3292435023
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hot-resize/package.nix b/pkgs/by-name/ho/hot-resize/package.nix
> @@ -15,16 +15,16 @@
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "hot-resize";
> -  version = "0.1.6";
> +  version = "0.1.7";

```suggestion
  version = "0.1.7";
  __structuredAttrs = true;
```
If you don't mind. Otherwise, LGTM
