From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beammp-launcher: init at 2.7.0
Date: Wed, 03 Sep 2025 18:15:11 +0000
Message-ID: <439559.rc2319817192@nixpkgs.nixlore.dev>
In-Reply-To: <439559.patch.65f42173f170@nixpkgs.nixlore.dev>
References: <439559@nixpkgs.nixlore.dev> <439559.patch.65f42173f170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439559#discussion_r2319817192
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beammp-launcher/package.nix b/pkgs/by-name/be/beammp-launcher/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  nativeBuildInputs = [
> +    installShellFiles
> +
> +    cmake
> +    curl
> +    httplib
> +    nlohmann_json
> +    openssl

some of these probably need to go in `buildInputs` instead.

I recommend enabling `strictDeps = true;` and finagling with the position of each input until it builds.
