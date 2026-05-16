From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcb2gcode: 3.0.2 -> 3.0.4
Date: Sat, 16 May 2026 23:05:13 +0000
Message-ID: <520898.rc3253702639@nixpkgs.nixlore.dev>
In-Reply-To: <520898.patch.76a286052e7b@nixpkgs.nixlore.dev>
References: <520898@nixpkgs.nixlore.dev> <520898.patch.76a286052e7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520898#discussion_r3253702639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcb2gcode/package.nix b/pkgs/by-name/pc/pcb2gcode/package.nix
> @@ -2,48 +2,53 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-tuVEtynzC9VBBm5tNNkdSr8Rrj3Oy5QOI6jNTmsIXbs=";
>    };
>  
> -  configureFlags = [
> -    (lib.withFeatureAs true "boost" boost.dev)
> +  patches = [
> +    ./boost-1.89.patch

If this is not already submitted upstream, we should do that.
