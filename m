From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disktest: init at 2.1.0
Date: Mon, 13 Jul 2026 20:30:19 +0000
Message-ID: <476870.rc3573930234@nixpkgs.nixlore.dev>
In-Reply-To: <476870.patch.11f9d1079a2a@nixpkgs.nixlore.dev>
References: <476870@nixpkgs.nixlore.dev> <476870.patch.11f9d1079a2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476870#discussion_r3573930234
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/disktest/package.nix b/pkgs/by-name/di/disktest/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    mainProgram = "disktest";
> +    description = "Solid State Disk (SSD), USB Stick, SD-Card, Hard Disk (HDD) tester";
> +    homepage = "https://github.com/mbuesch/disktest";

```suggestion
    homepage = "https://github.com/mbuesch/disktest";
    changelog = "https://github.com/mbuesch/disktest/releases/tag/disktest-${finalAttrs.version}";
```
