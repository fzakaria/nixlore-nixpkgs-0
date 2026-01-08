From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/mkOption: improve mkOption documentation
Date: Thu, 08 Jan 2026 16:45:35 +0000
Message-ID: <478096.rc2673098863@nixpkgs.nixlore.dev>
In-Reply-To: <478096.patch.c80a1dea363f@nixpkgs.nixlore.dev>
References: <478096@nixpkgs.nixlore.dev> <478096.patch.c80a1dea363f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478096#discussion_r2673098863
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -77,12 +77,12 @@ rec {
>    isOption = lib.isType "option";
>  
>    /**
> -    Creates an Option attribute set. `mkOption` accepts an attribute set with the following keys:
> +    Creates an Option for the module system.

```suggestion
    Creates an Option declaration for use with the module system.
```

For context: distinct from evaluated options that have `loc`, definitions, `value`, etc. (But that's not what we're *describing* here)
