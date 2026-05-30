From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] barracuda: init at 0.5
Date: Sat, 30 May 2026 14:50:21 +0000
Message-ID: <525969.rc3328894331@nixpkgs.nixlore.dev>
In-Reply-To: <525969.patch.93a201c4b609@nixpkgs.nixlore.dev>
References: <525969@nixpkgs.nixlore.dev> <525969.patch.93a201c4b609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525969#discussion_r3328894331
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/barracuda/package.nix b/pkgs/by-name/ba/barracuda/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +
> +  meta = {
> +    description = "Multi architecture, multi language compiler with the intended goal of allowing for cross platform development on GPU's and CPU's.";
> +    homepage = "https://github.com/Zaneham/BarraCUDA";
> +    downloadPage = "https://github.com/Zaneham/BarraCUDA/releases/tag/v${finalAttrs.version}";

Download page is less relevant, but changelog might be interesting
```suggestion
    downloadPage = "https://github.com/Zaneham/BarraCUDA/releases/tag/v${finalAttrs.version}";
    changelog = "https://github.com/Zaneham/BarraCUDA/releases/tag/v${finalAttrs.version}";
```
