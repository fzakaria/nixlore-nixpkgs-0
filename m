From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python-aliases: cleanup and keep sorted
Date: Tue, 28 Oct 2025 12:57:04 +0000
Message-ID: <456439.rc2469481813@nixpkgs.nixlore.dev>
In-Reply-To: <456439.patch.76a7fa035199@nixpkgs.nixlore.dev>
References: <456439@nixpkgs.nixlore.dev> <456439.patch.76a7fa035199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456439#discussion_r2469481813
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -274,7 +271,6 @@ mapAliases {
>    orderedset = throw "orderedset has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
>    orm = throw "orm has been removed as it is unmaintained"; # added 2025-08-27
>    paho-mqtt_2 = throw "'paho-mqtt_2' has been renamed to/replaced by 'paho-mqtt'" paho-mqtt; # Converted to throw 2025-10-28
> -  pam = python-pam; # added 2020-09-07.

Probably just needs to remove the `.`
