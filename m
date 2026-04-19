From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Sun, 19 Apr 2026 01:39:01 +0000
Message-ID: <506150.rc3106134117@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3102706982@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3102706982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3106134117
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm-unwrapped/package.nix b/pkgs/by-name/mp/mpm-unwrapped/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  lib,
> +  versionCheckHook,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "mpm";
> +  version = "2026.3";
> +
> +  passthru.supportedPlatforms = {

I guess this is fine.  I'm just not a fan of introducing custom attributes...
