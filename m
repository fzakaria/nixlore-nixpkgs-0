From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] keepercommander: init at 17.1.3
Date: Thu, 21 Aug 2025 18:54:28 +0000
Message-ID: <435507.rc2291885106@nixpkgs.nixlore.dev>
In-Reply-To: <435507.patch.db20e7d26c2e@nixpkgs.nixlore.dev>
References: <435507@nixpkgs.nixlore.dev> <435507.patch.db20e7d26c2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435507#discussion_r2291885106
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keepercommander/default.nix b/pkgs/development/python-modules/keepercommander/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    aiortc
> +  ];
> +
> +  pythonImportsCheck = [ "keepercommander" ];
> +
> +  meta = {
> +    description = "Command-line interface and SDK for Keeper Password Manager";
> +    homepage = "https://github.com/Keeper-Security/Commander";

Or whatever the executable name is.
```suggestion
    description = "Command-line interface and SDK for Keeper Password Manager";
    changelog = "https://github.com/Keeper-Security/Commander/releases/tag/v${version}";
    mainProgram = "keepercommander";
    homepage = "https://github.com/Keeper-Security/Commander";
```
