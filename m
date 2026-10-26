From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dfir-ntfs: init at 1.1.19
Date: Mon, 26 Oct 2026 01:05:09 +0000
Message-ID: <456982.rc4373222176@nixpkgs.nixlore.dev>
In-Reply-To: <456982.patch.274c4e7b0445@nixpkgs.nixlore.dev>
References: <456982@nixpkgs.nixlore.dev> <456982.patch.274c4e7b0445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456982#discussion_r4373222176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4404,6 +4404,8 @@ self: super: with self; {
>  
>    dfdiskcache = callPackage ../development/python-modules/dfdiskcache { };
>  
> +  dfir_ntfs = callPackage ../development/python-modules/dfir_ntfs { };

```suggestion
  dfir-ntfs = callPackage ../development/python-modules/dfir-ntfs { };
```
