From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wealthfolio-server: init at 3.5.2, nixos/wealthfolio: init
Date: Thu, 21 May 2026 01:49:31 +0000
Message-ID: <522410.rc3278144728@nixpkgs.nixlore.dev>
In-Reply-To: <522410.patch.dc4c196c3512@nixpkgs.nixlore.dev>
References: <522410@nixpkgs.nixlore.dev> <522410.patch.dc4c196c3512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522410#discussion_r3278144728
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wealthfolio-server/package.nix b/pkgs/by-name/we/wealthfolio-server/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +    pname = "wealthfolio-server";
> +    version = "3.4.0";
> +
> +    src = fetchFromGitHub {
> +      owner = "wealthfolio";
> +      repo = "wealthfolio";
> +      rev = "v${finalAttrs.version}";

```suggestion
      tag = "v${finalAttrs.version}";
```

`tag` is generally preferred unless referencing a commit hash
