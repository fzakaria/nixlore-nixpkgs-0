From: "mcjocobe" <mcjocobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zuban: init at 0.0.21
Date: Thu, 04 Sep 2025 19:30:59 +0000
Message-ID: <440133.rc2323275856@nixpkgs.nixlore.dev>
In-Reply-To: <440133.rc2322785506@nixpkgs.nixlore.dev>
References: <440133@nixpkgs.nixlore.dev> <440133.rc2322785506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440133#discussion_r2323275856
X-GitHub-Login: mcjocobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zu/zuban/package.nix b/pkgs/by-name/zu/zuban/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  buildAndTestSubdir = "crates/zuban";
> +
> +  cargoHash = "sha256-sZFc+kjerR7a6JzVb0zQXCfYuJVNnoYUihgLd3qrDLM=";
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgram = "${placeholder "out"}/bin/zuban";

No problem, thanks for the feedback
