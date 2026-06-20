From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bender: 0.28.2 -> 0.32.0
Date: Sat, 20 Jun 2026 04:03:54 +0000
Message-ID: <532944.rc3445424109@nixpkgs.nixlore.dev>
In-Reply-To: <532944.patch.15f85c338ebb@nixpkgs.nixlore.dev>
References: <532944@nixpkgs.nixlore.dev> <532944.patch.15f85c338ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532944#discussion_r3445424109
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bender/package.nix b/pkgs/by-name/be/bender/package.nix
> @@ -3,28 +3,79 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    installShellFiles
> +    python3
> +  ];
> +
> +  preCheck = "export NO_COLOR=1";

You might want to add a comment explaining that the tests fail without this?
