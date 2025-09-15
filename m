From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyprlandPlugins.mkHyprlandPlugin: support finalAttrs through lib.extendMkDerivation; update hyprland plugins
Date: Mon, 15 Sep 2025 13:47:02 +0000
Message-ID: <443076.rc2349065099@nixpkgs.nixlore.dev>
In-Reply-To: <443076.patch.1e788edb892a@nixpkgs.nixlore.dev>
References: <443076@nixpkgs.nixlore.dev> <443076.patch.1e788edb892a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443076#discussion_r2349065099
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hycov.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hycov.nix
> @@ -1,20 +1,19 @@
> [...]
>    pluginName = "hycov";
>    version = "0.41.2.1";
>  
>    src = fetchFromGitHub {
>      owner = "DreamMaoMao";
>      repo = "hycov";
> -    rev = version;
> +    tag = finalAttrs.version;

Should we just drop this plugin? Looks like the repo was archived https://github.com/DreamMaoMao/hycov
