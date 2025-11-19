From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] geforce-infinity: init at 1.2.0
Date: Wed, 19 Nov 2025 08:56:33 +0000
Message-ID: <463130.rc2541109428@nixpkgs.nixlore.dev>
In-Reply-To: <463130.patch.b5dd362452a0@nixpkgs.nixlore.dev>
References: <463130@nixpkgs.nixlore.dev> <463130.patch.b5dd362452a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463130#discussion_r2541109428
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geforce-infinity/package.nix b/pkgs/by-name/ge/geforce-infinity/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ];
> +
> +  desktopEntry = makeDesktopItem {
> +    name = "geforce-infinity";
> +    desktopName = "Geforce Infinity";
> +    exec = "geforce-infinity";
> +    icon = "geforce-infinity";
> +  };

```suggestion
  desktopItems = [ (makeDesktopItem {
    name = "geforce-infinity";
    desktopName = "Geforce Infinity";
    exec = "geforce-infinity";
    icon = "geforce-infinity";
  }) ];
```

(Apply format)
