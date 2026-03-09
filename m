From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncthing: fix ignorePatterns error
Date: Mon, 09 Mar 2026 21:45:11 +0000
Message-ID: <496885.rc2908101585@nixpkgs.nixlore.dev>
In-Reply-To: <496885.patch.0233be9d19a2@nixpkgs.nixlore.dev>
References: <496885@nixpkgs.nixlore.dev> <496885.patch.0233be9d19a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496885#discussion_r2908101585
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/syncthing/folders.nix b/nixos/tests/syncthing/folders.nix
> @@ -88,6 +94,15 @@ in
>                  "notB"
>                ];
>              };
> +            folders."foo bar" = {

```suggestion
            # Test how we handle white spaces in folder IDs
            folders."foo bar" = {
```
