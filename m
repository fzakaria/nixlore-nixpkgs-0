From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ww-manager: init at 2.1.12
Date: Tue, 11 Aug 2026 16:23:59 +0000
Message-ID: <551550.rc3759775283@nixpkgs.nixlore.dev>
In-Reply-To: <551550.patch.7bf5024fd857@nixpkgs.nixlore.dev>
References: <551550@nixpkgs.nixlore.dev> <551550.patch.7bf5024fd857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551550#discussion_r3759775283
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ww-manager/default.nix b/pkgs/development/python-modules/ww-manager/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    description = "Wuthering Waves game client CLI manager";
> +    homepage = "https://github.com/timetetng/wutheringwaves-cli-manager";
> +    changelog = "https://github.com/timetetng/wutheringwaves-cli-manager/releases/tag/v${version}";
> +    license = licenses.mit;
> +    maintainers = [ yefada ];
> +    mainProgram = "ww";
> +  };
> +}

Missing EOL, formatter should add it

https://github.com/user-attachments/assets/7e14f9e5-94b7-423b-94a1-2ac444a2c221
