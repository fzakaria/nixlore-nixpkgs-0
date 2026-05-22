From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests/cosmic: move core logic into a dedicated script
Date: Fri, 22 May 2026 22:05:04 +0000
Message-ID: <519448.rc3291410391@nixpkgs.nixlore.dev>
In-Reply-To: <519448.patch.5b01aec3e870@nixpkgs.nixlore.dev>
References: <519448@nixpkgs.nixlore.dev> <519448.patch.5b01aec3e870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519448#discussion_r3291410391
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cosmic/default.nix b/nixos/tests/cosmic/default.nix
> @@ -0,0 +1,180 @@
> [...]
> +    '';
> +    installPhase = ''
> +      mkdir $out
> +      mv empty.pdf $out/empty.pdf
> +    '';
> +  };
> +  # Use `writeShellScriptBin` instead of `writeShellScript` so that the
> +  # process name in the journald log appears as 'cosmicTest[$pid]'

👍
