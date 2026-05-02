From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixfmt-rs: init at 0.1.4
Date: Sat, 02 May 2026 19:29:26 +0000
Message-ID: <515926.rc3177113659@nixpkgs.nixlore.dev>
In-Reply-To: <515926.rc3177064671@nixpkgs.nixlore.dev>
References: <515926@nixpkgs.nixlore.dev> <515926.rc3177064671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515926#discussion_r3177113659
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

Where is this description comes from ? I mean, is it something you build up yourself ?

FYI, I used `nix-init` to build the base file and automatically fill in the `meta` stuff, and the description field comes from the project's repository. I always did that. Is this a bad practice ? Should it be rephrased in this case ?
