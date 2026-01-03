From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brotato: init at 1.1.13.2
Date: Sat, 03 Jan 2026 01:02:21 +0000
Message-ID: <476437.rc2658618600@nixpkgs.nixlore.dev>
In-Reply-To: <476437.rc2658610756@nixpkgs.nixlore.dev>
References: <476437@nixpkgs.nixlore.dev> <476437.rc2658610756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476437#discussion_r2658618600
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brotato/package.nix b/pkgs/by-name/br/brotato/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    copyDesktopItems
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +
> +    makeWrapper ${lib.getExe godot3} $out/bin/brotato \

Verified:

```
(deck@brenton-go store)$ ls 79f3y3mwd7jnnwpvi7ll5kbipdg4wnpr-godot3-3.6/bin
godot3
(deck@brenton-go store)$ ls jd1kwkqznqicvysswwsxkq6v20qv4l52-godot3-3.6/bin/
godot3
```
