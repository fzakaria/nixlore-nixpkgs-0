From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.keyoxide: migrate from nodePackages
Date: Mon, 20 Oct 2025 17:57:38 +0000
Message-ID: <453924.rc2445726977@nixpkgs.nixlore.dev>
In-Reply-To: <453924.patch.9227e50841ab@nixpkgs.nixlore.dev>
References: <453924@nixpkgs.nixlore.dev> <453924.patch.9227e50841ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453924#discussion_r2445726977
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -146,6 +146,7 @@ mapAliases {
>    inherit (pkgs) javascript-typescript-langserver; # added 2023-08-19
>    inherit (pkgs) kaput-cli; # added 2024-12-03
>    karma = pkgs.karma-runner; # added 2023-07-29
> +  keyoxide = pkgs.keyoxide-cli; # Added 2025-10-20

Why not
```suggestion
  keyoxide = pkgs.keyoxide; # Added 2025-10-20
```
?
