From: "DmitrySkibitsky" <DmitrySkibitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastpotify: init at 0.7.1
Date: Wed, 09 Sep 2026 06:20:40 +0000
Message-ID: <559639.rc3965246950@nixpkgs.nixlore.dev>
In-Reply-To: <559639.rc3941943446@nixpkgs.nixlore.dev>
References: <559639@nixpkgs.nixlore.dev> <559639.rc3941943446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559639#discussion_r3965246950
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastpotify/package.nix b/pkgs/by-name/fa/fastpotify/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  cargoHash = "sha256-wC3tq8xj9tLYmZkvnsoHgYaTAtnwmktL1lAifeK0ui8=";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    cmake
> +    rustPlatform.bindgenHook
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [ makeWrapper ];

@iedame fixed
