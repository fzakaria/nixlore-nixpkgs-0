From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pangolin-cli: init at 0.2.0
Date: Wed, 24 Dec 2025 09:05:39 +0000
Message-ID: <473806.rc2645195957@nixpkgs.nixlore.dev>
In-Reply-To: <473806.patch.a772721da00b@nixpkgs.nixlore.dev>
References: <473806@nixpkgs.nixlore.dev> <473806.patch.a772721da00b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473806#discussion_r2645195957
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pangolin-cli/package.nix b/pkgs/by-name/pa/pangolin-cli/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    versionCheckHook
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    make build
> +    runHook postBuild
> +  '';

```suggestion
```

Just use our own build. I don't see there's anything particular meaningful in the Makefile.
