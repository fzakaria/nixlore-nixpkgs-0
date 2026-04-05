From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlctl: init at 0.1.5
Date: Sun, 05 Apr 2026 17:57:30 +0000
Message-ID: <506913.rc3037161898@nixpkgs.nixlore.dev>
In-Reply-To: <506913.patch.44fa3d50ab37@nixpkgs.nixlore.dev>
References: <506913@nixpkgs.nixlore.dev> <506913.patch.44fa3d50ab37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506913#discussion_r3037161898
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wlctl/package.nix b/pkgs/by-name/wl/wlctl/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "TUI for managing WiFi using NetworkManager (impala-nm)";
> +    homepage = "https://github.com/aashish-thapa/wlctl";
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.gpl3Only;
> +    maintainers = [ ];

you must add a maintainer entry for yourself before adding packages and/or NixOS modules. also, maintainer entry should be added in a separate commit (within this PR! don't open a new one) that _precedes_ newly added content
