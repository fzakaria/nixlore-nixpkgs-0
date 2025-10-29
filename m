From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Wed, 29 Oct 2025 18:55:00 +0000
Message-ID: <456521.rc2474824939@nixpkgs.nixlore.dev>
In-Reply-To: <456521.patch.ee3ccfdce2ec@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.patch.ee3ccfdce2ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r2474824939
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pt/pterodactyl-panel/package.nix b/pkgs/by-name/pt/pterodactyl-panel/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  pname = "pterodactyl-panel";
> +  version = "1.11.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "pterodactyl";
> +    repo = "panel";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-Os8fTkruiUh6+ec5txhVgXPSDC2/LaCtvij7rQuWy0U=";

```suggestion
    hash = "sha256-Os8fTkruiUh6+ec5txhVgXPSDC2/LaCtvij7rQuWy0U=";
```
