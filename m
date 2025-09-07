From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hidamari: init at 3.6
Date: Sun, 07 Sep 2025 12:52:38 +0000
Message-ID: <440747.rc2328672811@nixpkgs.nixlore.dev>
In-Reply-To: <440747.rc2328397458@nixpkgs.nixlore.dev>
References: <440747@nixpkgs.nixlore.dev> <440747.rc2328397458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440747#discussion_r2328672811
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hidamari/package.nix b/pkgs/by-name/hi/hidamari/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "hidamari";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "jeffshee";
> +    repo = "hidamari";
> +    rev = "v${version}";

Done, thanks
