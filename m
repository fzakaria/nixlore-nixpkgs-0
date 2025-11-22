From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Sat, 22 Nov 2025 19:31:13 +0000
Message-ID: <463237.rc2553317889@nixpkgs.nixlore.dev>
In-Reply-To: <463237.rc2543714502@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev> <463237.rc2543714502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#discussion_r2553317889
X-GitHub-Login: RossComputerGuy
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

There's no confusion I've seen with other wrappers. I don't understand why it shouldn't be suffixed with `-wrapper`. It's a very common thing to have with wrappers.
