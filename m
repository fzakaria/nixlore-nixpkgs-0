From: "chocoblocko9" <chocoblocko9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tdlib-purple: init at 2.1.1
Date: Mon, 29 Jun 2026 18:50:31 +0000
Message-ID: <536731.rc3494003567@nixpkgs.nixlore.dev>
In-Reply-To: <536731.patch.1e81f43b1fec@nixpkgs.nixlore.dev>
References: <536731@nixpkgs.nixlore.dev> <536731.patch.1e81f43b1fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536731#discussion_r3494003567
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    sha256 = "sha256-H7fb/kYSjplrazwMbqQD9uLVUadIsn+O810G4Qhx6Rk=";
> +  };
> +
> +  preConfigure = ''
> +    sed -i -e 's|DESTINATION.*PURPLE_PLUGIN_DIR}|DESTINATION "lib/purple-2|' CMakeLists.txt
> +    sed -i -e 's|DESTINATION.*PURPLE_DATA_DIR}|DESTINATION "share|' CMakeLists.txt
> +  '';
> +

```suggestion

strictDeps = true;

```
