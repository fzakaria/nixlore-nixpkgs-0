From: "MCB-SMART-BOY" <MCB-SMART-BOY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gridix: init at 3.0.0
Date: Fri, 19 Dec 2025 21:58:04 +0000
Message-ID: <472483.rc2636413289@nixpkgs.nixlore.dev>
In-Reply-To: <472483.rc2636339873@nixpkgs.nixlore.dev>
References: <472483@nixpkgs.nixlore.dev> <472483.rc2636339873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472483#discussion_r2636413289
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gridix/package.nix b/pkgs/by-name/gr/gridix/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "gridix";
> +  version = "0.5.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "MCB-SMART-BOY";
> +    repo = "Gridix";
> +    rev = "v${version}";

Sorry, my fault.
