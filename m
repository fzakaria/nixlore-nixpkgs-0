From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zuban: init at 0.0.21
Date: Thu, 04 Sep 2025 16:49:25 +0000
Message-ID: <440133.rc2322785506@nixpkgs.nixlore.dev>
In-Reply-To: <440133.patch.76f5eebb27c4@nixpkgs.nixlore.dev>
References: <440133@nixpkgs.nixlore.dev> <440133.patch.76f5eebb27c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440133#discussion_r2322785506
X-GitHub-Login: GaetanLepage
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

Sorry, didn't catch this earlier. You can get rid of this line as it is the default.
As soon as that's done I'll merge. Sorry for the back-and-forth.
