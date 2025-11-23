From: "gesperon" <gesperon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.keeper-pam-webrtc-rs: init at 1.1.6
Date: Sun, 23 Nov 2025 14:29:27 +0000
Message-ID: <460390.rc2554117605@nixpkgs.nixlore.dev>
In-Reply-To: <460390.rc2554093307@nixpkgs.nixlore.dev>
References: <460390@nixpkgs.nixlore.dev> <460390.rc2554093307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460390#discussion_r2554117605
X-GitHub-Login: gesperon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix b/pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  nativeBuildInputs = with rustPlatform; [
> +    cargoSetupHook
> +    maturinBuildHook
> +  ];
> +
> +  configurePhase = ''
> +    touch README.md

```
       >   Caused by: Failed to read readme specified in pyproject.toml, which should be at /build/keeper_pam_webrtc_rs-1.1.6/README.md
       >   Caused by: failed to open file `/build/keeper_pam_webrtc_rs-1.1.6/README.md`: No such file or directory (os error 2)
```
