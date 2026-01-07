From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncthingtray: 2.0.5 -> 2.0.6
Date: Wed, 07 Jan 2026 14:59:48 +0000
Message-ID: <477706.rc2668807499@nixpkgs.nixlore.dev>
In-Reply-To: <477706.patch.80221fa7e691@nixpkgs.nixlore.dev>
References: <477706@nixpkgs.nixlore.dev> <477706.patch.80221fa7e691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477706#discussion_r2668807499
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncthingtray-minimal/package.nix b/pkgs/by-name/sy/syncthingtray-minimal/package.nix
> @@ -0,0 +1,11 @@
> [...]
> +
> +syncthingtray.override {
> +  webviewSupport = false;
> +  jsSupport = false;
> +  kioPluginSupport = false;
> +  plasmoidSupport = false;
> +  systemdSupport = true;
> +}

That really should be a seperate commit!
