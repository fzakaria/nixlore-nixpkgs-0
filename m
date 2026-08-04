From: "tincotema" <tincotema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{pytango,zapf,quango,pluto}: init
Date: Tue, 04 Aug 2026 16:24:22 +0000
Message-ID: <547650.rc3714333221@nixpkgs.nixlore.dev>
In-Reply-To: <547650.rc3703444078@nixpkgs.nixlore.dev>
References: <547650@nixpkgs.nixlore.dev> <547650.rc3703444078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547650#discussion_r3714333221
X-GitHub-Login: tincotema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytango/default.nix b/pkgs/development/python-modules/pytango/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +  pythonImportsCheck = [ "tango" ];
> +
> +  meta = {
> +    description = "Python bindings for the cppTango library, part of the Tango Distributed Control System toolkit";
> +    homepage = "https://www.tango-controls.org/";
> +    changelog = "https://gitlab.com/tango-controls/pytango/-/releases";
> +    license = lib.licenses.lgpl3Only;
> +    maintainers = with lib.maintainers; [ tincotema ];

will do
