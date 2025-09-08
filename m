From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pixelmatch: init at 0.3.0 and fix folium
Date: Mon, 08 Sep 2025 19:54:12 +0000
Message-ID: <439528.rc2331220551@nixpkgs.nixlore.dev>
In-Reply-To: <439528.patch.2aa4bd6d50a6@nixpkgs.nixlore.dev>
References: <439528@nixpkgs.nixlore.dev> <439528.patch.2aa4bd6d50a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439528#discussion_r2331220551
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pixelmatch/default.nix b/pkgs/development/python-modules/pixelmatch/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "pixelmatch" ];
> +
> +  meta = {
> +    description = "A pixel-level image comparison library";
> +    homepage = "https://github.com/${owner}/${repo}";
> +    changelog = "${meta.homepage}/tree/v${version}#changelog";

```suggestion
    homepage = "https://github.com/whtsky/pixelmatch-py";
    changelog = "https://github.com/whtsky/pixelmatch-py/tree/v${version}#changelog";
```
