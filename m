From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-themes.catppuccin: init at 2.1.3
Date: Mon, 31 Aug 2026 16:01:11 +0000
Message-ID: <558312.rc3896159307@nixpkgs.nixlore.dev>
In-Reply-To: <558312.patch.635fa06ec0ff@nixpkgs.nixlore.dev>
References: <558312@nixpkgs.nixlore.dev> <558312.patch.635fa06ec0ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558312#discussion_r3896159307
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/themes/catppuccin/package.nix b/pkgs/servers/home-assistant/themes/catppuccin/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = {
> +    description = "Soothing pastel theme for Home Assistant";
> +    homepage = "https://github.com/catppuccin/home-assistant";
> +    changelog = "https://github.com/catppuccin/home-assistant/releases/tag/v${src.tag}";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.CardboardTurkey ];
> +  };
> +}

```suggestion
})
```
