From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixfmt-rs: init at 0.1.4
Date: Sat, 02 May 2026 21:52:41 +0000
Message-ID: <515926.rc3177276479@nixpkgs.nixlore.dev>
In-Reply-To: <515926.rc3177064671@nixpkgs.nixlore.dev>
References: <515926@nixpkgs.nixlore.dev> <515926.rc3177064671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515926#discussion_r3177276479
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-rs/package.nix b/pkgs/by-name/ni/nixfmt-rs/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
> +
> +  nativeCheckInputs = [ nixfmt ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A from-scratch Rust reimplementation of nixfmt that produces byte-identical output to the Haskell original";

You're right, I updated it.
