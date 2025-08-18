From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiro: init at 0.2.13
Date: Mon, 18 Aug 2025 20:32:56 +0000
Message-ID: <425607.rc2283404555@nixpkgs.nixlore.dev>
In-Reply-To: <425607.patch.184593c9c413@nixpkgs.nixlore.dev>
References: <425607@nixpkgs.nixlore.dev> <425607.patch.184593c9c413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425607#discussion_r2283404555
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiro/package.nix b/pkgs/by-name/ki/kiro/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  commandLineArgs = extraCommandLineArgs;
> +
> +  version = "0.2.13";
> +  pname = "kiro";
> +
> +  # You can find the current VSCode version in the About dialog:
> +  # workbench.action.showAboutDialog (Help: About)
> +  vscodeVersion = "1.94.0";

I guess this still needs to be handled manually, but that's fine.
