From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprselect: init at 0.53.0
Date: Sat, 16 May 2026 10:51:20 +0000
Message-ID: <486807.rc3252695233@nixpkgs.nixlore.dev>
In-Reply-To: <486807.patch.b0e43b13e7f4@nixpkgs.nixlore.dev>
References: <486807@nixpkgs.nixlore.dev> <486807.patch.b0e43b13e7f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486807#discussion_r3252695233
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprselect.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprselect.nix
> @@ -0,0 +1,26 @@
> [...]
> +mkHyprlandPlugin (finalAttrs: {
> +  pluginName = "hyprselect";
> +  version = "0.53.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "jmanc3";
> +    repo = "hyprselect";
> +    rev = "f9651b5fd64c730ee164a6fee6a08d0398dcbe0a";

Releases do seem to be tagged. So you could make this
`tag = "v${finalAttrs.version}";`
