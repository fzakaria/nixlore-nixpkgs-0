From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chartdb: init at 1.19.0
Date: Thu, 01 Jan 2026 17:47:03 +0000
Message-ID: <473469.rc2656516127@nixpkgs.nixlore.dev>
In-Reply-To: <473469.rc2654342913@nixpkgs.nixlore.dev>
References: <473469@nixpkgs.nixlore.dev> <473469.rc2654342913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473469#discussion_r2656516127
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chartdb/package.nix b/pkgs/by-name/ch/chartdb/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +in
> +buildNpmPackage {
> +  pname = name;
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = name;
> +    repo = name;

fixed by https://github.com/NixOS/nixpkgs/pull/473469/commits/294c40f3415e498560413c25463183897594c122
