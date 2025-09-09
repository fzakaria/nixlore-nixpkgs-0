From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxidized: use defaultGemConfig
Date: Tue, 09 Sep 2025 14:28:25 +0000
Message-ID: <441440.rc2333840027@nixpkgs.nixlore.dev>
In-Reply-To: <441440.patch.6874e7414cf6@nixpkgs.nixlore.dev>
References: <441440@nixpkgs.nixlore.dev> <441440.patch.6874e7414cf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441440#discussion_r2333840027
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxidized/package.nix b/pkgs/by-name/ox/oxidized/package.nix
> @@ -27,43 +18,7 @@ bundlerApp {
> [...]
> -    };
> -
> -    psych = attrs: {
> -      buildInputs = [ libyaml ];
> -      nativeBuildInputs = [ pkg-config ];
> -    };
> -  };
> +  gemConfig = defaultGemConfig;

Actually, that is the default already 😅 but that is not that important.
