From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.icalendar: build offline documentation
Date: Wed, 08 Oct 2025 19:42:50 +0000
Message-ID: <449545.rc2414854864@nixpkgs.nixlore.dev>
In-Reply-To: <449545.rc2411083249@nixpkgs.nixlore.dev>
References: <449545@nixpkgs.nixlore.dev> <449545.rc2411083249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449545#discussion_r2414854864
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/icalendar/default.nix b/pkgs/development/python-modules/icalendar/default.nix
> @@ -9,12 +9,16 @@
> [...]
> +  pydata-sphinx-theme,
>  }:
>  
>  buildPythonPackage rec {
>    version = "6.3.1";
>    pname = "icalendar";
>    pyproject = true;
> +  outputs = [ "out" "doc" ];

Polished. My bad, I really have to configure nix auto-formatting in my $EDITOR.
