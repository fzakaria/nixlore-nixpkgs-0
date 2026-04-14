From: "herrwiese" <herrwiese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openthread-border-router: init at 0-unstable-2025-06-12
Date: Tue, 14 Apr 2026 19:23:00 +0000
Message-ID: <502388.rc3081868290@nixpkgs.nixlore.dev>
In-Reply-To: <502388.patch.5e7cbf669671@nixpkgs.nixlore.dev>
References: <502388@nixpkgs.nixlore.dev> <502388.patch.5e7cbf669671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502388#discussion_r3081868290
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    ./firewall-script.patch
> +  ];
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    cmake
> +    nodejs
> +    (lib.getBin bashNonInteractive)

```suggestion
```

This is a runtime dependency and should go into `buildInputs`.
