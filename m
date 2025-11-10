From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reevr: add build options, add mrtnvgr to maintainers
Date: Mon, 10 Nov 2025 18:43:46 +0000
Message-ID: <460283.rc2511599632@nixpkgs.nixlore.dev>
In-Reply-To: <460283.patch.7a72af18f6ef@nixpkgs.nixlore.dev>
References: <460283@nixpkgs.nixlore.dev> <460283.patch.7a72af18f6ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460283#discussion_r2511599632
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reevr/package.nix b/pkgs/by-name/re/reevr/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    pushd REEVR_artefacts/Release
> +      mkdir -p $out/bin
> +      cp Standalone/REEV-R $out/bin

```suggestion
      install -Dm755 Standalone/REEV-R -t $out/bin
```
