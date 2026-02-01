From: "manuelVo" <manuelVo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] eden: init at 0.1.1
Date: Sun, 01 Feb 2026 15:24:04 +0000
Message-ID: <485097.rc2751389876@nixpkgs.nixlore.dev>
In-Reply-To: <485097.patch.8c40c044b6b6@nixpkgs.nixlore.dev>
References: <485097@nixpkgs.nixlore.dev> <485097.patch.8c40c044b6b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485097#discussion_r2751389876
X-GitHub-Login: manuelVo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/eden/package.nix b/pkgs/by-name/ed/eden/package.nix
> @@ -0,0 +1,229 @@
> [...]
> +let
> +  # Old yuzu compat list, the project does not publish its own at the moment
> +  compat-list = fetchurl {
> +    url = "https://raw.githubusercontent.com/flathub/org.yuzu_emu.yuzu/4abf1d239aba843180abfed58fa8541432fece5b/compatibility_list.json";
> +    hash = "sha256-OC22KdawYK9yKiffqc1rtgrBanVExYMi9jqhvkwMD6w=";
> +  };
> +
> +  # TODO: Build this ourselves

If you'd like, you can take inspiration for nx_tzdb building from my package: https://gist.github.com/manuelVo/33e10e0ddbc1945aa911199c2fd405c8#file-eden-nix-L156-L194
