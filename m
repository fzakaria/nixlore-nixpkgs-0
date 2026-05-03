From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixfmt-rs: init at 0.1.4
Date: Sun, 03 May 2026 09:20:13 +0000
Message-ID: <515926.rc3177900809@nixpkgs.nixlore.dev>
In-Reply-To: <515926.rc3177064671@nixpkgs.nixlore.dev>
References: <515926@nixpkgs.nixlore.dev> <515926.rc3177064671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515926#discussion_r3177900809
X-GitHub-Login: dtomvan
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

Yes, I wrote something shorter and without starting with the indefinite article. That's how I got there.
