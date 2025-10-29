From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvemap: rename -> vulnx
Date: Wed, 29 Oct 2025 12:51:54 +0000
Message-ID: <456695.rc2472903957@nixpkgs.nixlore.dev>
In-Reply-To: <456695.patch.e7cecb4ef2b4@nixpkgs.nixlore.dev>
References: <456695@nixpkgs.nixlore.dev> <456695.patch.e7cecb4ef2b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456695#discussion_r2472903957
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -468,6 +468,7 @@ mapAliases {
>    cudaPackages_12_5 = throw "CUDA 12.5 has been removed from Nixpkgs, as it is unmaintained upstream and depends on unsupported compilers"; # Added 2025-08-08
>    cups-kyodialog3 = throw "'cups-kyodialog3' has been renamed to/replaced by 'cups-kyodialog'"; # Converted to throw 2025-10-27
>    curlHTTP3 = lib.warnOnInstantiate "'curlHTTP3' has been removed, as 'curl' now has HTTP/3 support enabled by default" curl; # Added 2025-08-22
> +  cvemap = throw "'cvemap' has been renamed to/replaced by 'vulnx'"; # Converted to vulnx 2025-10-29

```suggestion
  cvemap = vulnx; # Added 2025-10-29
```
for the time being that should not be a throw
