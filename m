From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabiew: 0.11.0 -> 0.11.1
Date: Thu, 18 Sep 2025 16:10:21 +0000
Message-ID: <442533.rc2360102571@nixpkgs.nixlore.dev>
In-Reply-To: <442533.patch.7b3b69d261cc@nixpkgs.nixlore.dev>
References: <442533@nixpkgs.nixlore.dev> <442533.patch.7b3b69d261cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442533#discussion_r2360102571
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabiew/package.nix b/pkgs/by-name/ta/tabiew/package.nix
> @@ -3,21 +3,25 @@
>    fetchFromGitHub,
>    rustPlatform,
>    installShellFiles,
> +  perl,

why do we need perl now?
