From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chartdb: init at 1.19.0
Date: Thu, 01 Jan 2026 17:40:46 +0000
Message-ID: <473469.rc2656513163@nixpkgs.nixlore.dev>
In-Reply-To: <473469.rc2654342361@nixpkgs.nixlore.dev>
References: <473469@nixpkgs.nixlore.dev> <473469.rc2654342361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473469#discussion_r2656513163
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chartdb/package.nix b/pkgs/by-name/ch/chartdb/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +}:
> +let
> +  name = "chartdb";
> +  version = "1.19.0"; # https://github.com/chartdb/chartdb/releases
> +in
> +buildNpmPackage {
> +  pname = name;
> +  inherit version;

line 12 fixed per https://github.com/NixOS/nixpkgs/pull/473469#discussion_r2654342913 by https://github.com/NixOS/nixpkgs/pull/473469/commits/294c40f3415e498560413c25463183897594c122

awaiting line 13 confirmation https://github.com/NixOS/nixpkgs/pull/473469#discussion_r2656510452
