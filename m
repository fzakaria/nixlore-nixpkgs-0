From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] simplelogin: init module and package
Date: Sat, 02 May 2026 22:20:03 +0000
Message-ID: <515907.rc3177303114@nixpkgs.nixlore.dev>
In-Reply-To: <515907.patch.6851c104c646@nixpkgs.nixlore.dev>
References: <515907@nixpkgs.nixlore.dev> <515907.patch.6851c104c646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515907#discussion_r3177303114
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiospamc/default.nix b/pkgs/development/python-modules/aiospamc/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = with lib; {
> +    description = "An asyncio-based library to communicate with SpamAssassin's SPAMD service";

```suggestion
    description = "Asyncio-based library to communicate with SpamAssassin's SPAMD service";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
