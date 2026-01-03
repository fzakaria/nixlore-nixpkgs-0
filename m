From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopeed: fix libgopeed
Date: Sat, 03 Jan 2026 07:08:20 +0000
Message-ID: <476420.rc2658771094@nixpkgs.nixlore.dev>
In-Reply-To: <476420.patch.d6e2f76cc060@nixpkgs.nixlore.dev>
References: <476420@nixpkgs.nixlore.dev> <476420.patch.d6e2f76cc060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476420#discussion_r2658771094
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopeed/package.nix b/pkgs/by-name/go/gopeed/package.nix
> @@ -31,6 +31,11 @@ let
>  
>      vendorHash = "sha256-rIj4T+NEqWla6/+ofosTwagL4/VMovDp1NEYMuzbOrQ=";
>  
> +    preBuild = ''

```suggestion
    # Fix C23 compat
    preBuild = ''
```
