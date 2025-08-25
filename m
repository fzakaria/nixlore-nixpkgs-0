From: "ktechmidas" <ktechmidas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Mon, 25 Aug 2025 06:42:38 +0000
Message-ID: <436160.rc2297253499@nixpkgs.nixlore.dev>
In-Reply-To: <436160.rc2296371016@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.rc2296371016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2297253499
X-GitHub-Login: ktechmidas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +  nmgui = stdenv.mkDerivation rec {
> +    pname = "nmgui";
> +    version = "1.0.0";
> +
> +    src = fetchFromGitHub {
> +      owner = "s-adi-dev";
> +      repo = "nmgui";
> +      tag = "v1.0.0";

See above but we do now use ${version}
