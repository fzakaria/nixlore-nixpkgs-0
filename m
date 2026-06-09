From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] barracuda: init at 0.5
Date: Tue, 09 Jun 2026 17:57:17 +0000
Message-ID: <525969.rc3382785463@nixpkgs.nixlore.dev>
In-Reply-To: <525969.patch.93a201c4b609@nixpkgs.nixlore.dev>
References: <525969@nixpkgs.nixlore.dev> <525969.patch.93a201c4b609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525969#discussion_r3382785463
X-GitHub-Login: GaetanLepage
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
> +    description = "Multi architecture, multi language compiler with the intended goal of allowing for cross platform development on GPU's and CPU's";
> +    homepage = "https://github.com/Zaneham/BarraCUDA";
> +    changelog = "https://github.com/Zaneham/BarraCUDA/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/Zaneham/BarraCUDA/releases/tag/${finalAttrs.src.tag}";
```
nit
