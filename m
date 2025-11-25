From: "echozio" <echozio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] piko: init at 0.10.0
Date: Tue, 25 Nov 2025 14:53:39 +0000
Message-ID: <460880.rc2560297745@nixpkgs.nixlore.dev>
In-Reply-To: <460880.rc2560132992@nixpkgs.nixlore.dev>
References: <460880@nixpkgs.nixlore.dev> <460880.rc2560132992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460880#discussion_r2560297745
X-GitHub-Login: echozio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piko/package.nix b/pkgs/by-name/pi/piko/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +}:
> +buildGoModule rec {
> +  pname = "piko";
> +  version = "0.8.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "andydunstall";
> +    repo = "bore";

I wish I could tell you how that became bore, but I have no idea. Fixed it
