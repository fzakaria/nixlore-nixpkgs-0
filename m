From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zatackax: init at 1.1.0
Date: Sun, 02 Nov 2025 07:57:53 +0000
Message-ID: <457599.rc2484311918@nixpkgs.nixlore.dev>
In-Reply-To: <457599.patch.d9430cfe41e2@nixpkgs.nixlore.dev>
References: <457599@nixpkgs.nixlore.dev> <457599.patch.d9430cfe41e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457599#discussion_r2484311918
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zatackax/package.nix b/pkgs/by-name/za/zatackax/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  meta = {
> +    description = "Open-source remake of the early computer game \"Achtung, die Kurve!\"";
> +    homepage = "https://github.com/simenheg/zatackax";
> +    changelog = "https://github.com/simenheg/zatackax/releases";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = [ lib.maintainers.alch-emi ];
> +    mainProgram = "zatackax";
> +  };

```suggestion
        platforms = lib.platforms.linux;
  };
```
