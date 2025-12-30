From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyhaj: init at version 0.2.0
Date: Tue, 30 Dec 2025 19:27:17 +0000
Message-ID: <474820.rc2653714450@nixpkgs.nixlore.dev>
In-Reply-To: <474820.rc2651759614@nixpkgs.nixlore.dev>
References: <474820@nixpkgs.nixlore.dev> <474820.rc2651759614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474820#discussion_r2653714450
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-tui-rs/package.nix b/pkgs/by-name/je/jellyfin-tui-rs/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  buildFeatures = lib.optional mpris "mpris";
> +
> +  meta = {
> +    description = "Terminal client for Jellyfin trying to reimplement parts of the web ui";
> +    license = lib.licenses.mit;
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];
> +    mainProgram = "jellyfin-tui-rs";
> +    homepage = "https://github.com/owo-uwu-nyaa/jellyfin-tui-rs";

I am not sure what are the requirements for new packages but what you mention is what refrained me from merging. 
Seems like there is a flake in the repo now, which can act as a workaround until the program matures enough to get merged ?
