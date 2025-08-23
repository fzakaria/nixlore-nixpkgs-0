From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Sat, 23 Aug 2025 15:16:18 +0000
Message-ID: <436160.rc2296137262@nixpkgs.nixlore.dev>
In-Reply-To: <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2296137262
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +        --add-flags "$out/opt/nmgui/app/main.py" \
> +        "''${gappsWrapperArgs[@]}"
> +    '';
> +
> +    meta = with lib; {
> +      description = "A graphical NetworkManager interface for Linux";
> +      homepage = "https://github.com/s-adi-dev/nmgui";
> +      license = licenses.gpl3;

`lib.licenses.gpl3Plus`

https://github.com/s-adi-dev/nmgui/blob/4664e8a2eeae790cdaa2840dbfb7fbb80e376900/LICENSE

>  This program is free software: you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.
