From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python-aliases: cleanup and keep sorted
Date: Tue, 28 Oct 2025 12:55:42 +0000
Message-ID: <456439.rc2469477908@nixpkgs.nixlore.dev>
In-Reply-To: <456439.patch.76a7fa035199@nixpkgs.nixlore.dev>
References: <456439@nixpkgs.nixlore.dev> <456439.patch.76a7fa035199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456439#discussion_r2469477908
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -178,7 +178,6 @@ mapAliases {
>    GeoIP = throw "'GeoIP' has been renamed to/replaced by 'geoip'" geoip; # Converted to throw 2025-10-28
>    github3_py = throw "'github3_py' has been renamed to/replaced by 'github3-py'" github3-py; # Converted to throw 2025-10-28
>    GitPython = throw "'GitPython' has been renamed to/replaced by 'gitpython'" gitpython; # Converted to throw 2025-10-28
> -  glances = throw "glances has moved to pkgs.glances"; # added 2020-20-28

In this case, the date should be fixed beforehand (surely month 20 doesn't exist) - and then automation will handle it.
