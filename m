From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanban: init at 0.1.16
Date: Mon, 27 Oct 2025 09:24:43 +0000
Message-ID: <456042.rc2464945623@nixpkgs.nixlore.dev>
In-Reply-To: <456042.patch.2ca9e6f7ef7b@nixpkgs.nixlore.dev>
References: <456042@nixpkgs.nixlore.dev> <456042.patch.2ca9e6f7ef7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456042#discussion_r2464945623
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanban/package.nix b/pkgs/by-name/ka/kanban/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    homepage = "https://github.com/fulsomenko/kanban";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ fulsomenko ];
> +    mainProgram = "kanban";
> +    platforms = lib.platforms.all;
> +  };
> +
> +  passthru.updateScript = nix-update-script { };

move to meta before
