From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound-ce: 8.3.1 -> 8.4.1
Date: Sun, 05 Apr 2026 04:16:30 +0000
Message-ID: <468937.rc3036381388@nixpkgs.nixlore.dev>
In-Reply-To: <468937.patch.667c210b4b2c@nixpkgs.nixlore.dev>
References: <468937@nixpkgs.nixlore.dev> <468937.patch.667c210b4b2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468937#discussion_r3036381388
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bloodhound-ce/package.nix b/pkgs/by-name/bl/bloodhound-ce/package.nix
> @@ -17,13 +18,13 @@ let
>    # reference: https://github.com/SpecterOps/BloodHound/blob/main/dockerfiles/bloodhound.Dockerfile
>  
>    pname = "bloodhound-ce";
> -  version = "8.3.1";
> +  version = "8.4.1";

```suggestion
  version = "8.9.1";
  azurehoundVersion = "v2.11.0";
  sharphoundVersion = "v2.11.0";
```
