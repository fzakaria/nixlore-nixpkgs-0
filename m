From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ament-cmake: init at 2.9.0, python3Packages.ament-index-python: init at 1.14.0, ament-lint: init at 0.21.0
Date: Fri, 20 Nov 2026 16:50:18 +0000
Message-ID: <517456.rc4645189500@nixpkgs.nixlore.dev>
In-Reply-To: <517456.patch.50bba9b52740@nixpkgs.nixlore.dev>
References: <517456@nixpkgs.nixlore.dev> <517456.patch.50bba9b52740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517456#discussion_r4645189500
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ament-xmllint/default.nix b/pkgs/development/python-modules/ament-xmllint/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  packageFormat3Xsd = fetchurl {
> +    url = "http://download.ros.org/schema/package_format3.xsd";
> +    hash = "sha256-WFIBgJy/jIHsWk19hNgn9Gdt1ipLwKgS2npIXeoq1Do=";
> +  };
> +
> +  rosPackageCatalog = writeText "ros-packages-catalog.xml" ''
> +    <?xml version="1.0"?>
> +    <!DOCTYPE catalog PUBLIC "-//OASIS//DTD XML Catalogs V1.1//EN" "http://www.oasis-open.org/committees/entity/release/1.1/catalog.dtd">

This isn't HTTPS either?
