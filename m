From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pluginval: init at 1.0.4
Date: Sat, 13 Sep 2025 13:06:38 +0000
Message-ID: <442616.rc2346593706@nixpkgs.nixlore.dev>
In-Reply-To: <442616.patch.8d665b5b7aa2@nixpkgs.nixlore.dev>
References: <442616@nixpkgs.nixlore.dev> <442616.patch.8d665b5b7aa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442616#discussion_r2346593706
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/pluginval/package.nix b/pkgs/by-name/pl/pluginval/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    sha256 = "sha256-j4Lb3pcw0931o63OvTTaIm2UzvYDIjmnaCXGvKB4gwM=";
> +    fetchSubmodules = true;
> +  };
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +  buildInputs = [

Try to add a blank line between every attribute so it's easier to read.
