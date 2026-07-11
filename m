From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: add override for web version
Date: Sat, 11 Jul 2026 13:32:45 +0000
Message-ID: <539062.rc3564257593@nixpkgs.nixlore.dev>
In-Reply-To: <539062.patch.93de10dc0d3b@nixpkgs.nixlore.dev>
References: <539062@nixpkgs.nixlore.dev> <539062.patch.93de10dc0d3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539062#discussion_r3564257593
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11170,4 +11208,6 @@ with pkgs;
>      enableWayland = false;
>      enableX11 = true;
>    };
> +
> +  feishin = feishin.override { webVersion = true; };

```suggestion
  feishin-web = feishin.override { webVersion = true; };
```
