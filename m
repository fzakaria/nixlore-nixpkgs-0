From: "edror12" <edror12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellium-desktop: init at 0-unstable-2026-07-23
Date: Mon, 27 Jul 2026 18:34:26 +0000
Message-ID: <546102.rc3659920193@nixpkgs.nixlore.dev>
In-Reply-To: <546102.rc3653615801@nixpkgs.nixlore.dev>
References: <546102@nixpkgs.nixlore.dev> <546102.rc3653615801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546102#discussion_r3659920193
X-GitHub-Login: edror12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellium-desktop/package.nix b/pkgs/by-name/je/jellium-desktop/package.nix
> @@ -0,0 +1,208 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +        cargo run \
> +        --release \
> +        --manifest-path src/xtask/Cargo.toml \
> +        -- build --cef-path ${cef}
> +        runHook postBuild

Made it follow the rest of the file
