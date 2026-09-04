From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.corefreq: Use finalAttrs to make overrideable
Date: Fri, 04 Sep 2026 07:59:13 +0000
Message-ID: <559675.rc3932062542@nixpkgs.nixlore.dev>
In-Reply-To: <559675.patch.f292edf21654@nixpkgs.nixlore.dev>
References: <559675@nixpkgs.nixlore.dev> <559675.patch.f292edf21654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559675#discussion_r3932062542
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/corefreq/default.nix b/pkgs/os-specific/linux/corefreq/default.nix
> @@ -8,20 +8,20 @@
> [...]
>    pname = "corefreq";
>    version = "2.1.2";
>  
>    src = fetchFromGitHub {
>      owner = "cyring";
>      repo = "CoreFreq";
> -    rev = version;
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
