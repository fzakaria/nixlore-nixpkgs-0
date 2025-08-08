From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bork: init at 0.4.0-unstable-2025-04-18
Date: Fri, 08 Aug 2025 17:44:11 +0000
Message-ID: <431913.rc2263665902@nixpkgs.nixlore.dev>
In-Reply-To: <431913.patch.8edab4fd19cc@nixpkgs.nixlore.dev>
References: <431913@nixpkgs.nixlore.dev> <431913.patch.8edab4fd19cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431913#discussion_r2263665902
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bork/package.nix b/pkgs/by-name/bo/bork/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  zigBuildFlags = [ "--release=fast" ];
> +
> +  postPatch = ''
> +    ln -s ${callPackage ./deps.nix { }} $ZIG_GLOBAL_CACHE_DIR/p
> +  '';
> +
> +  meta = {
> +    description = "A TUI chat client tailored for livecoding on Twitch";

```suggestion
    description = "TUI chat client tailored for livecoding on Twitch";
```
Not start with the definite or an indefinite article.
