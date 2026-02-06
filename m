From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linphonePackages.linphone-desktop-bin: init at 6.1.2
Date: Fri, 06 Feb 2026 13:50:14 +0000
Message-ID: <487595.rc2774251544@nixpkgs.nixlore.dev>
In-Reply-To: <487595.rc2774187441@nixpkgs.nixlore.dev>
References: <487595@nixpkgs.nixlore.dev> <487595.rc2774187441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487595#discussion_r2774251544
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

I had that at first, but I am not sure what naming schema linphone will decide on.
Currently the last versions are named like this on the release page:
```
Linphone-5.3.3.AppImage
Linphone-6.0.0-CallEdition-x86_64.AppImage 
Linphone-6.0.1-CallEdition-x86_64.AppImage
Linphone-6.1.0-x86_64.AppImage
```
The current way of naming would allow them to change the suffix and the update script would still work.

Should I change it, so we have a clean version and if they change the naming convention again we simply modify it manually?
