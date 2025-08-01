From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydle: init at 1.1.0
Date: Fri, 01 Aug 2025 09:11:27 +0000
Message-ID: <429343.rc2247408339@nixpkgs.nixlore.dev>
In-Reply-To: <429343.patch.e964eef816de@nixpkgs.nixlore.dev>
References: <429343@nixpkgs.nixlore.dev> <429343.patch.e964eef816de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429343#discussion_r2247408339
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydle/default.nix b/pkgs/development/python-modules/pydle/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  __darwinAllowLocalNetworking = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "An IRCv3-compliant Python 3 IRC library";

```suggestion
    description = "IRCv3-compliant Python 3 IRC library";
```
