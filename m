From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazyjira: init at 2.19.2
Date: Mon, 06 Jul 2026 20:39:09 +0000
Message-ID: <504570.rc3531916534@nixpkgs.nixlore.dev>
In-Reply-To: <504570.rc3506432463@nixpkgs.nixlore.dev>
References: <504570@nixpkgs.nixlore.dev> <504570.rc3506432463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504570#discussion_r3531916534
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazyjira/package.nix b/pkgs/by-name/la/lazyjira/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  lib,
> +  nix-update-script,
> +  versionCheckHook,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "lazyjira";
> +  version = "2.6.1";

Applied, thanks!  I'll squash when I get a change.
