From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] aic8800: init at 1.0.7
Date: Wed, 27 Aug 2025 09:15:29 +0000
Message-ID: <437452.rc2303364435@nixpkgs.nixlore.dev>
In-Reply-To: <437452.r3158971492@nixpkgs.nixlore.dev>
References: <437452@nixpkgs.nixlore.dev> <437452.r3158971492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437452#discussion_r2303364435
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -712,6 +712,8 @@ in
>  
>          xpad-noone = callPackage ../os-specific/linux/xpad-noone { };
>  
> +        aic8800 = callPackage ../by-name/ai/aic8800 { };

```suggestion
        aic8800 = callPackage ../by-name/ai/aic8800/package.nix { };
```
Omitting the filename causes nix to search for `default.nix` instead.
