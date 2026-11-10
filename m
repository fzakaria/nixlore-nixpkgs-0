From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] galene-stt: init at 0.4; nixos/galene-stt: init
Date: Tue, 10 Nov 2026 15:16:33 +0000
Message-ID: <583596.rc4526664174@nixpkgs.nixlore.dev>
In-Reply-To: <583596@nixpkgs.nixlore.dev>
References: <583596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583596#discussion_r4526664174
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/galene-stream/package.nix b/pkgs/by-name/ga/galene-stream/package.nix
> @@ -95,6 +95,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      changelog = "https://github.com/erdnaxe/galene-stream/releases/tag/${finalAttrs.src.tag}";
>      license = lib.licenses.mit;
>      platforms = lib.platforms.linux;
> +    teams = with lib.teams; [ ngi ];
>      inherit (galene.meta) maintainers;

```suggestion
    inherit (galene.meta) maintainers teams;
```
