From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moribito: init at 0.2.6
Date: Mon, 15 Sep 2025 15:06:39 +0000
Message-ID: <443173.rc2349319484@nixpkgs.nixlore.dev>
In-Reply-To: <443173.patch.2c837c087e4a@nixpkgs.nixlore.dev>
References: <443173@nixpkgs.nixlore.dev> <443173.patch.2c837c087e4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443173#discussion_r2349319484
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moribito/package.nix b/pkgs/by-name/mo/moribito/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    changelog = "https://github.com/ericschmar/moribito/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ kumpelinus ];
> +    mainProgram = "moribito";
> +    platforms = lib.platforms.linux;
> +  };
> +
> +  passthru.updateScript = nix-update-script { };

Passthrus are traditionally set right above `meta`
