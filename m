From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pike: init at v8.0.2020
Date: Mon, 21 Jul 2025 20:27:04 +0000
Message-ID: <427071.rc2220241282@nixpkgs.nixlore.dev>
In-Reply-To: <427071.patch.3321f37e3252@nixpkgs.nixlore.dev>
References: <427071@nixpkgs.nixlore.dev> <427071.patch.3321f37e3252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427071#discussion_r2220241282
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pike/package.nix b/pkgs/by-name/pi/pike/package.nix
> @@ -0,0 +1,196 @@
> [...]
> +      #!/bin/sh
> +      export PIKE_MODULE_PATH="$out/lib/pike8.0/modules"
> +      exec "$out/bin/.pike8.0-wrapped" -m"$out/lib/pike8.0/master.pike" "\$@"
> +      EOF
> +      chmod +x $out/bin/pike8.0
> +    '';
> +  };
> +in

Even though it is just used for bootstraping, you should still put a meta block for licensing, maintainers, platforms, mainProgram, and description.
