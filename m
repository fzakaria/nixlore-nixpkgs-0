From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] legendsbrowser2: init at 2.0.10
Date: Tue, 14 Oct 2025 12:09:46 +0000
Message-ID: <450632.rc2428924560@nixpkgs.nixlore.dev>
In-Reply-To: <450632.r3335261119@nixpkgs.nixlore.dev>
References: <450632@nixpkgs.nixlore.dev> <450632.r3335261119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450632#discussion_r2428924560
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/legends-browser2/default.nix b/pkgs/games/dwarf-fortress/legends-browser2/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    "-w"
> +    "-X main.Version=${version}"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A multi-platform, open source, legends viewer for dwarf fortress 0.47 written in go.";

```suggestion
    description = "Multi-platform, open source, legends viewer for dwarf fortress 0.47 written in go";
```
