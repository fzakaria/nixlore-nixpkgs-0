From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odhcp6c: init at 0-unstable-2025-02-06
Date: Sun, 14 Sep 2025 18:13:02 +0000
Message-ID: <440702.rc2347484962@nixpkgs.nixlore.dev>
In-Reply-To: <440702.patch.76dc9802697e@nixpkgs.nixlore.dev>
References: <440702@nixpkgs.nixlore.dev> <440702.patch.76dc9802697e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440702#discussion_r2347484962
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odhcp6c/package.nix b/pkgs/by-name/od/odhcp6c/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  cmakeFlags = [
> +    "-DCMAKE_INSTALL_PREFIX=$out"
> +  ];
> +

```suggestion

  passthru.updateScript = unstableGitUpdater { };

```
