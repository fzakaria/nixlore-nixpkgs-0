From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vorssaint: init at 3.4.1
Date: Fri, 16 Oct 2026 00:54:56 +0000
Message-ID: <574546.rc4289793839@nixpkgs.nixlore.dev>
In-Reply-To: <574546.patch.5f3c800a7375@nixpkgs.nixlore.dev>
References: <574546@nixpkgs.nixlore.dev> <574546.patch.5f3c800a7375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574546#discussion_r4289793839
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vorssaint/package.nix b/pkgs/by-name/vo/vorssaint/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    cp -R Vorssaint.app "$out/Applications/"
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Modular macOS menu bar toolkit";
> +    homepage = "https://github.com/vorssaint/vorssaint-utils";
> +    changelog = "https://github.com/vorssaint/vorssaint-utils/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/vorssaint/vorssaint-utils/releases/tag/v${finalAttrs.version}";
```
And similar everywhere else
