From: "Smephite" <Smephite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bender: 0.28.2 -> 0.32.0
Date: Mon, 22 Jun 2026 11:10:01 +0000
Message-ID: <532944.rc3451737628@nixpkgs.nixlore.dev>
In-Reply-To: <532944.rc3445424109@nixpkgs.nixlore.dev>
References: <532944@nixpkgs.nixlore.dev> <532944.rc3445424109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532944#discussion_r3451737628
X-GitHub-Login: Smephite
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

👍 done
