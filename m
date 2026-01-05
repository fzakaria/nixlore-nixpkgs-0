From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-vertical-canvas: 1.4.10 -> 1.6.1
Date: Mon, 05 Jan 2026 21:33:38 +0000
Message-ID: <460606.rc2662867261@nixpkgs.nixlore.dev>
In-Reply-To: <460606.rc2513688936@nixpkgs.nixlore.dev>
References: <460606@nixpkgs.nixlore.dev> <460606.rc2513688936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460606#discussion_r2662867261
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix
> @@ -45,7 +45,10 @@ stdenv.mkDerivation rec {
>    meta = {
>      description = "Plugin for OBS Studio to add vertical canvas";
>      homepage = "https://github.com/Aitum/obs-vertical-canvas";
> -    maintainers = with lib.maintainers; [ flexiondotorg ];
> +    maintainers = with lib.maintainers; [
> +      flexiondotorg
> +      jonhermansen

Friendly ping @jonhermansen

Since it's a trivial change I tried to do it in order to avoid another round of review, but for some reason it doesn't work for me:
```console
nixpkgs ❯ git remote -v | grep jonhermansen
jonhermansen	git@github.com:jonhermansen/nixpkgs (fetch)
jonhermansen	git@github.com:jonhermansen/nixpkgs (push)
nixpkgs ❯ git push --force jonhermansen HEAD:obs-vertical-canvas-1.6.1
ERROR: Permission to jonhermansen/nixpkgs.git denied to gepbird.
fatal: Could not read from remote repository.

Please make sure you have the correct access rights
and the repository exists.
```
