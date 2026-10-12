From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundcraft: init at 0.5.0
Date: Mon, 12 Oct 2026 08:51:09 +0000
Message-ID: <572993.rc4246194092@nixpkgs.nixlore.dev>
In-Reply-To: <572993.patch.af0b4741faa5@nixpkgs.nixlore.dev>
References: <572993@nixpkgs.nixlore.dev> <572993.patch.af0b4741faa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572993#discussion_r4246194092
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soundcraft/package.nix b/pkgs/by-name/so/soundcraft/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "SoundCraft desktop app";
> +    homepage = "https://github.com/storytold/soundcraft";

```suggestion
    homepage = "https://github.com/storytold/soundcraft";
    changelog = "https://github.com/storytold/soundcraft/releases/tag/${finalAttrs.src.tag}";
```
