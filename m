From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo-runner: 11.3.1 -> 12.2.0
Date: Sun, 07 Dec 2025 22:28:35 +0000
Message-ID: <468244.rc2596654966@nixpkgs.nixlore.dev>
In-Reply-To: <468244.patch.9cb0ab61f4a9@nixpkgs.nixlore.dev>
References: <468244@nixpkgs.nixlore.dev> <468244.patch.9cb0ab61f4a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468244#discussion_r2596654966
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo-runner/package.nix b/pkgs/by-name/fo/forgejo-runner/package.nix
> @@ -42,17 +43,17 @@ let
>  in
>  buildGoModule rec {
>    pname = "forgejo-runner";
> -  version = "11.3.1";
> +  version = "12.1.1";

https://code.forgejo.org/forgejo/runner/releases/tag/v12.1.2 has been released since.
