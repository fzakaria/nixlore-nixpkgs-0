From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcb2gcode: 3.0.2 -> 3.0.4
Date: Sun, 17 May 2026 18:07:10 +0000
Message-ID: <520898.rc3255237111@nixpkgs.nixlore.dev>
In-Reply-To: <520898.rc3253702639@nixpkgs.nixlore.dev>
References: <520898@nixpkgs.nixlore.dev> <520898.rc3253702639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520898#discussion_r3255237111
X-GitHub-Login: tbutter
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

i'll create a PR there
