From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.colorize-pinyin: init at 2.1.1
Date: Sun, 07 Sep 2025 05:35:43 +0000
Message-ID: <440688.rc2328519087@nixpkgs.nixlore.dev>
In-Reply-To: <440688.rc2328518463@nixpkgs.nixlore.dev>
References: <440688@nixpkgs.nixlore.dev> <440688.rc2328518463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440688#discussion_r2328519087
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colorize-pinyin/default.nix b/pkgs/development/python-modules/colorize-pinyin/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  dependencies = [ ];
> +
> +  meta = {
> +    description = "search for chinese pinyin and wrap it with HTML.";
> +    homepage = "https://pypi.org/project/colorize-pinyin/";
> +    changelog = "https://pypi.org/project/colorize-pinyin/${version}";
> +    license = lib.licenses.wtfpl;
> +    maintainers = [ ];

also the [sole executable](https://github.com/ratijas/colorize_pinyin/blob/70694b1a8701323fa5fee2dd63df75c046ca58a7/setup.py#L47) must be set as `meta.mainProgram`
```suggestion
    maintainers = [ ];
    mainProgram = "colorize_pinyin";
```
