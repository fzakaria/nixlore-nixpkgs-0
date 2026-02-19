From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.browser-mod: init at 2.7.4
Date: Thu, 19 Feb 2026 23:36:34 +0000
Message-ID: <492233.rc2830658698@nixpkgs.nixlore.dev>
In-Reply-To: <492233.patch.00f7d9f47758@nixpkgs.nixlore.dev>
References: <492233@nixpkgs.nixlore.dev> <492233.patch.00f7d9f47758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492233#discussion_r2830658698
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/browser-mod/package.nix b/pkgs/servers/home-assistant/custom-components/browser-mod/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  npmDeps = fetchNpmDeps {
> +    inherit src;
> +    hash = "sha256-gvONQGQ91XZAygXDZnu7R/BPKa9T9l3f3EE6o39t0G0=";
> +  };
> +
> +  buildPhase = ''
> +    npm run build

npmBuildHook?
