From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logisim-ita: init at 2.16.2.0
Date: Fri, 25 Jul 2025 00:50:59 +0000
Message-ID: <428099.rc2229865615@nixpkgs.nixlore.dev>
In-Reply-To: <428099.patch.ce437b8a4f3f@nixpkgs.nixlore.dev>
References: <428099@nixpkgs.nixlore.dev> <428099.patch.ce437b8a4f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428099#discussion_r2229865615
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logisim-ita/package.nix b/pkgs/by-name/lo/logisim-ita/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  desktopToDarwinBundle,
> +  unzip,
> +}:
> +
> +let
> +  icon = fetchurl {
> +    url = "https://raw.githubusercontent.com/Logisim-Ita/Logisim/master/Logisim-Fork/src/main/java/resources/logisim/img/logisim-icon-128.png";
> +    sha256 = "0bs1q7br8svfcvvqwzq07sgi1v3hpmwrc5qfhmy8ffrfbdd33kv8";

use hash = "xxx" and SRI hash.
