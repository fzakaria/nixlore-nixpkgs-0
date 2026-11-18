From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playit: init at 2.1.0, nixos/playit: init module
Date: Wed, 18 Nov 2026 13:49:30 +0000
Message-ID: <587981.rc4615000226@nixpkgs.nixlore.dev>
In-Reply-To: <587981.patch.320875c76dee@nixpkgs.nixlore.dev>
References: <587981@nixpkgs.nixlore.dev> <587981.patch.320875c76dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587981#discussion_r4615000226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118134930.Map4thYYa2D9FTbUe0xMptvRQj0sznoKIwlcXorRZ7s@z>

> diff --git a/pkgs/by-name/pl/playit/package.nix b/pkgs/by-name/pl/playit/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    inherit (nixosTests) playit;
> +  };
> +
> +  meta = {
> +    mainProgram = "playit-cli";
> +    description = "Tool to expose game servers running on a local machine to the internet";
> +    homepage = "https://github.com/playit-cloud/playit-agent";
> +    changelog = "https://github.com/playit-cloud/playit-agent/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/playit-cloud/playit-agent/releases/tag/${finalAttrs.src.tag}";
```
