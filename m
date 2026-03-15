From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justx: init at 0.5.2
Date: Sun, 15 Mar 2026 23:01:01 +0000
Message-ID: <500202.rc2937491476@nixpkgs.nixlore.dev>
In-Reply-To: <500202.patch.ede39efd7785@nixpkgs.nixlore.dev>
References: <500202@nixpkgs.nixlore.dev> <500202.patch.ede39efd7785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500202#discussion_r2937491476
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/justx/package.nix b/pkgs/by-name/ju/justx/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    wrapProgram "$out/bin/justx" \
> +      --prefix PATH : "${lib.makeBinPath [ just ]}"
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "TUI command launcher built on top of just. Define recipes once, run them anywhere";

Sorry about this, but description should be a single dotless sentence :sweat_smile: 
```suggestion
    description = "TUI command launcher built on top of just";
```
