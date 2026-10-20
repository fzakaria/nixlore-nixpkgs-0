From: "potoo0" <potoo0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mihomo-tui: init at 0.6.0
Date: Tue, 20 Oct 2026 13:44:51 +0000
Message-ID: <547113.rc4325672158@nixpkgs.nixlore.dev>
In-Reply-To: <547113.rc4318214554@nixpkgs.nixlore.dev>
References: <547113@nixpkgs.nixlore.dev> <547113.rc4318214554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547113#discussion_r4325672158
X-GitHub-Login: potoo0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mihomo-tui/package.nix b/pkgs/by-name/mi/mihomo-tui/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  # `--version` initializes the config directory and requires a writable home.
> +  versionCheckKeepEnvironment = [ "HOME" ];
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = {
> +    description = "A simple TUI dashboard for monitoring and managing Mihomo via its REST API";

Applied
