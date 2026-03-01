From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chronicler: init at 0.47.0
Date: Sun, 01 Mar 2026 21:59:58 +0000
Message-ID: <495618.rc2869868708@nixpkgs.nixlore.dev>
In-Reply-To: <495618.patch.b088f496315d@nixpkgs.nixlore.dev>
References: <495618@nixpkgs.nixlore.dev> <495618.patch.b088f496315d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495618#discussion_r2869868708
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/chronicler/default.nix b/pkgs/applications/editors/chronicler/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  # autoPatchelfHook and wrapGAppsHook automatically fix binaries and set up GTK.
> +
> +  meta = with lib; {
> +    description = "A worldbuilding application";
> +    longDescription = ''
> +      Chronicler is an application for worldbuilding, allowing you to create
> +      and manage complex fictional worlds.
> +    '';

A 2 word description is not very indicative. Thus, lets move the `longDescription` into it, to give more context in the package search results.
```suggestion
    description = "Worldbuilding application to create and manager complex fictional worlds";
```
