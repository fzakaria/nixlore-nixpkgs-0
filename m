From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabiew: 0.11.0 -> 0.11.1
Date: Fri, 19 Sep 2025 15:03:39 +0000
Message-ID: <442533.rc2363219853@nixpkgs.nixlore.dev>
In-Reply-To: <442533.rc2360102571@nixpkgs.nixlore.dev>
References: <442533@nixpkgs.nixlore.dev> <442533.rc2360102571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442533#discussion_r2363219853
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

i see, openssl, kinda curious what they use it for
