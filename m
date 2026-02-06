From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linphonePackages.linphone-desktop-bin: init at 6.1.2
Date: Fri, 06 Feb 2026 14:52:12 +0000
Message-ID: <487595.rc2774550008@nixpkgs.nixlore.dev>
In-Reply-To: <487595.rc2774187441@nixpkgs.nixlore.dev>
References: <487595@nixpkgs.nixlore.dev> <487595.rc2774187441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487595#discussion_r2774550008
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linphone-bin/package.nix b/pkgs/by-name/li/linphone-bin/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  testers,
> +  linphone-bin,
> +  xvfb-run,
> +  dbus,
> +}:
> +let
> +  pname = "linphone-bin";
> +  version = "6.1.0-x86_64";

I changed it, so now the version is without the architecture.
