From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.google-play-scraper: init at 1.2.7, python3Packages.shelljob: init at 0.6.3, python3Packages.apksigtool: init at 0.1.0, python3Packages.httptools: init at 5.0.0, python3Packages.libsast: init at 3.1.8, mobsf: init at 4.5.2
Date: Mon, 07 Sep 2026 18:30:03 +0000
Message-ID: <435936.rc3951978486@nixpkgs.nixlore.dev>
In-Reply-To: <435936.patch.21c031b0a26a@nixpkgs.nixlore.dev>
References: <435936@nixpkgs.nixlore.dev> <435936.patch.21c031b0a26a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435936#discussion_r3951978486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ip2location/default.nix b/pkgs/development/python-modules/ip2location/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "IP2Location" ];
> +
> +  meta = {
> +    description = "IP geolocation library that enables the user to find the several information regarding the address";
> +    homepage = "www.ip2location.com";

```suggestion
    homepage = "https://www.ip2location.com";
    downloagPage = "https://github.com/ip2location/IP2Location-Python";
```

Why not run the tests https://github.com/ip2location/IP2Location-Python/tree/master/tests ?
