From: "YongDo-Hyun" <YongDo-Hyun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Sat, 22 Nov 2025 18:41:18 +0000
Message-ID: <463237.rc2553297367@nixpkgs.nixlore.dev>
In-Reply-To: <463237.rc2543714502@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev> <463237.rc2543714502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#discussion_r2553297367
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projtlauncher/package.nix b/pkgs/by-name/pr/projtlauncher/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +) "textToSpeechSupport only has an effect on Linux.";
> +
> +let
> +  projtlauncher' = projtlauncher-unwrapped.override { inherit msaClientID gamemodeSupport; };
> +in
> +
> +symlinkJoin {
> +  pname = "projtlauncher";

Even though it's technically a wrapper, I've kept the package name projtlauncher so that users familiar with the original launcher won't be confused and all existing documentation, scripts, and shortcuts will still work.
