From: "MCB-SMART-BOY" <MCB-SMART-BOY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gridix: init at 3.0.0
Date: Fri, 19 Dec 2025 21:58:38 +0000
Message-ID: <472483.rc2636414694@nixpkgs.nixlore.dev>
In-Reply-To: <472483.rc2636346689@nixpkgs.nixlore.dev>
References: <472483@nixpkgs.nixlore.dev> <472483.rc2636346689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472483#discussion_r2636414694
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gridix/package.nix b/pkgs/by-name/gr/gridix/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "MCB-SMART-BOY";
> +    repo = "Gridix";
> +    rev = "v${version}";
> +    hash = "sha256-E44kvbXNj4+rqj6ahnR0eoV+VTys9t/f92hqQgdnZZc=";
> +  };
> +
> +  cargoHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";

AHA, my fault, sorry.
