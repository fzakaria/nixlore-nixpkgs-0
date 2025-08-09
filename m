From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bork: init at 0.4.0-unstable-2025-04-18
Date: Sat, 09 Aug 2025 00:40:33 +0000
Message-ID: <431913.rc2264164623@nixpkgs.nixlore.dev>
In-Reply-To: <431913.rc2263665902@nixpkgs.nixlore.dev>
References: <431913@nixpkgs.nixlore.dev> <431913.rc2263665902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431913#discussion_r2264164623
X-GitHub-Login: yzhou216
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

Good catch
