From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piliplus: 2.1.0 -> 2.1.6.2
Date: Mon, 07 Sep 2026 23:23:25 +0000
Message-ID: <557448.rc3953103456@nixpkgs.nixlore.dev>
In-Reply-To: <557448.patch.f817e32dfee4@nixpkgs.nixlore.dev>
References: <557448@nixpkgs.nixlore.dev> <557448.patch.f817e32dfee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557448#discussion_r3953103456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piliplus/package.nix b/pkgs/by-name/pi/piliplus/package.nix
> @@ -26,12 +29,23 @@ flutter344.buildFlutterApplication {
> [...]
> +  ];
>  
>    pubspecLock = lib.importJSON ./pubspec.lock.json;
>    gitHashes = lib.importJSON ./git-hashes.json;
>  
> -  nativeBuildInputs = [ copyDesktopItems ];
> +  nativeBuildInputs = [
> +    git # used extensively in lib/scripts/patch.ps1

```suggestion
    gitMinimal # used extensively in lib/scripts/patch.ps1
```
