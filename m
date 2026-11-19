From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add yuri-becker (me) to tiddl maintainers
Date: Thu, 19 Nov 2026 22:54:24 +0000
Message-ID: <590591.rc4636203823@nixpkgs.nixlore.dev>
In-Reply-To: <590591.patch.3cb12f825fef@nixpkgs.nixlore.dev>
References: <590591@nixpkgs.nixlore.dev> <590591.patch.3cb12f825fef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590591#discussion_r4636203823
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiddl/package.nix b/pkgs/by-name/ti/tiddl/package.nix
> @@ -44,6 +44,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      homepage = "https://github.com/oskvr37/tiddl";
>      license = lib.licenses.asl20;
>      mainProgram = "tiddl";
> -    maintainers = [ lib.maintainers.quantenzitrone ];
> +    maintainers = [
> +      lib.maintainers.quantenzitrone
> +      lib.maintainers.yuri-becker
> +    ];

```suggestion
    maintainers = with lib.maintainers; [
      quantenzitrone
      yuri-becker
    ];
```
This might be a little more scalable/readable (and is a *very* common pattern throughout Nixpkgs).
