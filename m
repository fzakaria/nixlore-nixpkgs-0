From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linphonePackages.linphone-desktop-bin: init at 6.1.2
Date: Fri, 06 Feb 2026 13:55:59 +0000
Message-ID: <487595.rc2774280104@nixpkgs.nixlore.dev>
In-Reply-To: <487595.rc2774187441@nixpkgs.nixlore.dev>
References: <487595@nixpkgs.nixlore.dev> <487595.rc2774187441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487595#discussion_r2774280104
X-GitHub-Login: Naxdy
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

So, `CallEdition` is a different app from regular Linphone. If you were to package that, then `6.0.0-CallEdition` would be a valid identifier, since the suffix is part of the version / spin of that app.

To me it looks like they decided on a consistent naming scheme starting with `6.0.0`, being `x.y.z[-optionalInfix]-arch`, so I think we should be fine.
