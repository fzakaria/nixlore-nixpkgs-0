From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fusee-nano: fix version scheme
Date: Mon, 20 Jul 2026 12:55:14 +0000
Message-ID: <543810.rc3614412344@nixpkgs.nixlore.dev>
In-Reply-To: <543810.patch.359f71bd9cff@nixpkgs.nixlore.dev>
References: <543810@nixpkgs.nixlore.dev> <543810.patch.359f71bd9cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543810#discussion_r3614412344
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fusee-nano/package.nix b/pkgs/by-name/fu/fusee-nano/package.nix
> @@ -7,7 +7,7 @@
>  
>  stdenv.mkDerivation {
>    pname = "fusee-nano";
> -  version = "unstable-2023-05-17";
> +  version = "0.5.3-unstable-2023-05-17";

```suggestion
  version = "0.5.3-unstable-2023-05-18";
```
