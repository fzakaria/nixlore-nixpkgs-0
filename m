From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Allow meta.problems while preventing internal use of certain kinds
Date: Tue, 23 Jun 2026 19:49:33 +0000
Message-ID: <533376.rc3462518018@nixpkgs.nixlore.dev>
In-Reply-To: <533376.patch.7cc4d7dea884@nixpkgs.nixlore.dev>
References: <533376@nixpkgs.nixlore.dev> <533376.patch.7cc4d7dea884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533376#discussion_r3462518018
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -58,6 +58,32 @@ let
> [...]
> +          };
> +        }
> +      );
> +      internal = true;
> +      default = [ ];
> +      description = ''
> +        List of attribute paths to disallow from internal use.
> +      '';

In addition to https://github.com/NixOS/nixpkgs/pull/533376#discussion_r3462433077, should we also clarify:
```suggestion

        Should usually only be defined by Nixpkgs CI.
      '';
```
?
