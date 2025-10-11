From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] specify-cli: init at 0.0.19
Date: Sat, 11 Oct 2025 22:56:07 +0000
Message-ID: <451163.rc2423199113@nixpkgs.nixlore.dev>
In-Reply-To: <451163.r3327670668@nixpkgs.nixlore.dev>
References: <451163@nixpkgs.nixlore.dev> <451163.r3327670668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451163#discussion_r2423199113
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4031,6 +4031,7 @@ with pkgs;
>      pulseaudioSupport = config.pulseaudio or stdenv.hostPlatform.isLinux;
>    };
>  
> +  specify-cli = callPackage ../by-name/specify-cli { };

```suggestion
```
Packages within `by-name` should not be added in `top-level/all-packages.nix` because they are resolved automatically
