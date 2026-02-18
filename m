From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tft-cli: init at 0.0.38
Date: Wed, 18 Feb 2026 21:05:47 +0000
Message-ID: <485993.rc2824461563@nixpkgs.nixlore.dev>
In-Reply-To: <485993.patch.961974268bdd@nixpkgs.nixlore.dev>
References: <485993@nixpkgs.nixlore.dev> <485993.patch.961974268bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485993#discussion_r2824461563
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tft-cli/package.nix b/pkgs/by-name/tf/tft-cli/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    python-dotenv
> +    keyring
> +  ];
> +
> +  nativeCheckInputs = with python3Packages; [
> +    pytest
> +  ];
> +

```suggestion
```

Looks like tft-cli has no pytest test files.
