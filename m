From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] free42: 3.3.8 -> 3.3.10, plus42: init at 1.3.12
Date: Sun, 23 Nov 2025 20:22:37 +0000
Message-ID: <449165.rc2554300890@nixpkgs.nixlore.dev>
In-Reply-To: <449165.rc2554296243@nixpkgs.nixlore.dev>
References: <449165@nixpkgs.nixlore.dev> <449165.rc2554296243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449165#discussion_r2554300890
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/free42/package.nix b/pkgs/by-name/fr/free42/package.nix
> @@ -1,24 +1,21 @@
> [...]
> -    owner = "thomasokken";
> -    repo = "free42";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-L6WZM5/+ujM6hv85ppt9YiqHLkd0vYFx3nFVcJwzEBM=";
> +  version = "3.3.10";
> +
> +  src = fetchurl {
> +    url = "https://thomasokken.com/free42/upstream/free42-nologo-${version}.tgz";

On the projects' website (https://thomasokken.com/free42/) it links to this source, with the text "Package for GTK only, no HP logo, for building Linux packages".

Other distros also use this source, presumably because distributing the HP logo may have legal issues. (And the Debian package is literally called `free42-nologo`)
