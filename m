From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shapez-ce: init at 0-unstable-2026-10-16
Date: Fri, 19 Jun 2026 18:54:03 +0000
Message-ID: <436202.rc3444153305@nixpkgs.nixlore.dev>
In-Reply-To: <436202.rc3443895231@nixpkgs.nixlore.dev>
References: <436202@nixpkgs.nixlore.dev> <436202.rc3443895231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436202#discussion_r3444153305
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shapez-ce/package.nix b/pkgs/by-name/sh/shapez-ce/package.nix
> @@ -0,0 +1,204 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "io.shapez.community";
> +      desktopName = "shapez CE";
> +      exec = mainProgram;

This is contrary to the suggestion in https://github.com/NixOS/nixpkgs/pull/436202#pullrequestreview-4315996994, I don't really see a reason to change it back.
