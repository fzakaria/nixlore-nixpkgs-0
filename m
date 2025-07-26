From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logisim-ita: init at 2.16.2.0
Date: Sat, 26 Jul 2025 20:56:44 +0000
Message-ID: <428099.rc2233257640@nixpkgs.nixlore.dev>
In-Reply-To: <428099.patch.ce437b8a4f3f@nixpkgs.nixlore.dev>
References: <428099@nixpkgs.nixlore.dev> <428099.patch.ce437b8a4f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428099#discussion_r2233257640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logisim-ita/package.nix b/pkgs/by-name/lo/logisim-ita/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/Logisim-Ita/Logisim/releases/download/v${finalAttrs.version}/logisim-ita.jar";
> +    hash = "sha256-6/eoyU3kLF78M3OkHPvRu1LEyUzaXQ/BbfoG5uR9WgM=";
> +  };
> +
> +  icon = fetchurl {
> +    url = "https://raw.githubusercontent.com/Logisim-Ita/Logisim/master/Logisim-Fork/src/main/java/resources/logisim/img/logisim-icon-128.png";

We should pin a commit to not break the FOD hash when they ever change the file.
