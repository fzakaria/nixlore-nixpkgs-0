From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chronicler: init at 0.47.0
Date: Sun, 01 Mar 2026 22:31:18 +0000
Message-ID: <495625.rc2869908341@nixpkgs.nixlore.dev>
In-Reply-To: <495625.patch.a0f0e1fc70de@nixpkgs.nixlore.dev>
References: <495625@nixpkgs.nixlore.dev> <495625.patch.a0f0e1fc70de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495625#discussion_r2869908341
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chronicler/package.nix b/pkgs/by-name/ch/chronicler/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  # autoPatchelfHook and wrapGAppsHook automatically fix binaries and set up GTK.
> +
> +  meta = with lib; {
> +    description = "A worldbuilding application";

We want to be slightly more descriptive for the description, because it will appear in the package search results
```suggestion
    description = "Worldbuilding application to create and manager complex fictional worlds";
```
