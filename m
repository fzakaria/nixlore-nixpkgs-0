From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{pytango,zapf,quango,pluto}: init
Date: Mon, 03 Aug 2026 11:22:53 +0000
Message-ID: <547650.rc3703444078@nixpkgs.nixlore.dev>
In-Reply-To: <547650.patch.80a258587cad@nixpkgs.nixlore.dev>
References: <547650@nixpkgs.nixlore.dev> <547650.patch.80a258587cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547650#discussion_r3703444078
X-GitHub-Login: oddlama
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

Please add meta.platforms to the platforms supported by tango-cpp. Looks like only linux is supported (no darwin). probably the same for the other two packages
