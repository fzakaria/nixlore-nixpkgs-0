From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.webio-api: init at 0.1.11
Date: Thu, 28 Aug 2025 19:07:33 +0000
Message-ID: <436658.rc2308303464@nixpkgs.nixlore.dev>
In-Reply-To: <436658.patch.07d3d720ba95@nixpkgs.nixlore.dev>
References: <436658@nixpkgs.nixlore.dev> <436658.patch.07d3d720ba95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436658#discussion_r2308303464
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -3885,7 +3885,8 @@
>        ];
>      "nasweb" =
>        ps: with ps; [
> -      ]; # missing inputs: webio-api
> +        python-webio-api

```suggestion
        webio-api
```
