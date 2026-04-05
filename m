From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttplug-lite: init at 2.5.5
Date: Sun, 05 Apr 2026 19:34:16 +0000
Message-ID: <507021.rc3037263098@nixpkgs.nixlore.dev>
In-Reply-To: <507021.rc3037260645@nixpkgs.nixlore.dev>
References: <507021@nixpkgs.nixlore.dev> <507021.rc3037260645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507021#discussion_r3037263098
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buttplug-lite/package.nix b/pkgs/by-name/bu/buttplug-lite/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = "Simplified buttplug.io API for when JSON is infeasible";
> +    homepage = "https://github.com/runtime-shady-backroom/buttplug-lite";
> +    changelog = "https://github.com/runtime-shady-backroom/buttplug-lite/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.agpl3Only;
> +    platforms = lib.platforms.linux;

Sure, i cant test it myself tho, i dont have a single Darwin device.
