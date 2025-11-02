From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wheelwizard: init at 2.3.3
Date: Sun, 02 Nov 2025 16:59:07 +0000
Message-ID: <451649.rc2484907164@nixpkgs.nixlore.dev>
In-Reply-To: <451649.patch.fedf6ea39740@nixpkgs.nixlore.dev>
References: <451649@nixpkgs.nixlore.dev> <451649.patch.fedf6ea39740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451649#discussion_r2484907164
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/wheelwizard/package.nix b/pkgs/by-name/wh/wheelwizard/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "WheelWizard, Retro Rewind Launcher";
> +    homepage = "https://github.com/TeamWheelWizard/WheelWizard";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +    mainProgram = "bin/WheelWizard";

```suggestion
    mainProgram = "WheelWizard";
```
