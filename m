From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joplin-cli: migrate from nodePackages
Date: Tue, 04 Nov 2025 18:18:29 +0000
Message-ID: <457963.rc2491630607@nixpkgs.nixlore.dev>
In-Reply-To: <457963.rc2491604009@nixpkgs.nixlore.dev>
References: <457963@nixpkgs.nixlore.dev> <457963.rc2491604009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457963#discussion_r2491630607
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joplin-cli/package.nix b/pkgs/by-name/jo/joplin-cli/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  updateScript = ./update.sh;
> +
> +  meta = {
> +    changelog = "https://github.com/laurent22/joplin/releases/v${finalAttrs.version}";
> +    description = "Joplin CLI Client";

I just copied the description from the upstream package, which I thought was what I should do. Updated though.
