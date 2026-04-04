From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catimg: 2.7.0 -> 2.8.0
Date: Sat, 04 Apr 2026 13:26:20 +0000
Message-ID: <506618.rc3035581509@nixpkgs.nixlore.dev>
In-Reply-To: <506618.patch.9847fee5ab36@nixpkgs.nixlore.dev>
References: <506618@nixpkgs.nixlore.dev> <506618.patch.9847fee5ab36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506618#discussion_r3035581509
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catimg/package.nix b/pkgs/by-name/ca/catimg/package.nix
> @@ -2,31 +2,20 @@
> [...]
> +  version = "2.8.0";
>  
>    src = fetchFromGitHub {
>      owner = "posva";
>      repo = "catimg";
> -    rev = finalAttrs.version;
> -    sha256 = "0a2dswbv4xddb2l2d55hc43lzvjwrjs5z9am7v6i0p0mi2fmc89s";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
