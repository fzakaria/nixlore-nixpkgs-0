From: "YongDo-Hyun" <YongDo-Hyun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] projtlauncher: init at 0.0.3
Date: Mon, 15 Dec 2025 18:58:04 +0000
Message-ID: <469082.rc2620494872@nixpkgs.nixlore.dev>
In-Reply-To: <469082.rc2619995945@nixpkgs.nixlore.dev>
References: <469082@nixpkgs.nixlore.dev> <469082.rc2619995945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469082#discussion_r2620494872
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projtlauncher/package.nix b/pkgs/by-name/pr/projtlauncher/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +
> +  buildInputs = [
> +    kdePackages.qtbase
> +    kdePackages.qtsvg
> +  ]
> +  ++ lib.optional (
> +    lib.versionAtLeast kdePackages.qtbase.version "6" && stdenv.hostPlatform.isLinux
> +  ) kdePackages.qtwayland;

i applied this thanks
