From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixfmt-rs: init at 0.1.4
Date: Sat, 02 May 2026 18:46:39 +0000
Message-ID: <515926.rc3177065833@nixpkgs.nixlore.dev>
In-Reply-To: <515926.patch.baf250e5c616@nixpkgs.nixlore.dev>
References: <515926@nixpkgs.nixlore.dev> <515926.patch.baf250e5c616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515926#discussion_r3177065833
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-rs/package.nix b/pkgs/by-name/ni/nixfmt-rs/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    hash = "sha256-lfT+cFys0iJGkOgLO8LR7lnKMG7ZKJTVvOCm6dSBf8w=";
> +  };
> +
> +  cargoHash = "sha256-TmZi99xxTlSTpqr6k29CsnTK8qfj5gjs1AGkx1hcXCg=";
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";

Does this actually do anything? Or am I mistaken and is it defaulting to `$out/bin/nixfmt-rs`?
