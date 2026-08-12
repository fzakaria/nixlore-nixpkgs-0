From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librelane: 3.0.4 -> 3.0.8
Date: Wed, 12 Aug 2026 14:56:04 +0000
Message-ID: <551846.rc3767565065@nixpkgs.nixlore.dev>
In-Reply-To: <551846.patch.73a8c5c65fec@nixpkgs.nixlore.dev>
References: <551846@nixpkgs.nixlore.dev> <551846.patch.73a8c5c65fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551846#discussion_r3767565065
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
> @@ -23,14 +23,14 @@
>  
>  python3Packages.buildPythonApplication (finalAttrs: {
>    pname = "librelane";
> -  version = "3.0.4";
> +  version = "3.0.8";
>    pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
