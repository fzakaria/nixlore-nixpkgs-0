From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tail-tray: 0.2.23 -> 0.2.27
Date: Sun, 09 Nov 2025 17:49:47 +0000
Message-ID: <458744.rc2508218826@nixpkgs.nixlore.dev>
In-Reply-To: <458744.patch.cfbc41e7cbe4@nixpkgs.nixlore.dev>
References: <458744@nixpkgs.nixlore.dev> <458744.patch.cfbc41e7cbe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458744#discussion_r2508218826
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tail-tray/package.nix b/pkgs/by-name/ta/tail-tray/package.nix
> @@ -12,24 +12,15 @@
> [...]
>      tag = "v${version}";
> -    hash = "sha256-fnr7EheVG3G4oLAe9liAy5qCDED/7eL0mUiE0qXsco4=";
> +    hash = "sha256-/T7t8I1cfhNmTW277X8lz68qsp2KIDJPxAgUibh6O+w=";
>    };
>  
> -  patches = [
> -    # https://github.com/SneWs/tail-tray/pull/82
> -    (fetchpatch {

Remove fetchpatch from arguments.
