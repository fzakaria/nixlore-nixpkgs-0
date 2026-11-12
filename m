From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veusz: fix runtime
Date: Thu, 12 Nov 2026 06:13:36 +0000
Message-ID: <586342.rc4546957910@nixpkgs.nixlore.dev>
In-Reply-To: <586342.rc4542489251@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev> <586342.rc4542489251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342#discussion_r4546957910
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veusz/package.nix b/pkgs/by-name/ve/veusz/package.nix
> @@ -71,10 +92,41 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +    })
> +  ];
> +
>    meta = {
>      description = "Scientific plotting and graphing program with a GUI";
>      mainProgram = "veusz";
>      homepage = "https://veusz.github.io/";
> +    changelog = with finalAttrs.src; "https://github.com/${owner}/${repo}/releases/tag/${rev}";

+
