From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playit: init at 2.1.0, nixos/playit: init module
Date: Thu, 10 Dec 2026 13:53:28 +0000
Message-ID: <587981.rc4873367107@nixpkgs.nixlore.dev>
In-Reply-To: <587981.patch.320875c76dee@nixpkgs.nixlore.dev>
References: <587981@nixpkgs.nixlore.dev> <587981.patch.320875c76dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587981#discussion_r4873367107
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210135328.xmNJyNQv9UbR9Zc3h00kBXfPZgkxsT_PU5NPvKJ3uJE@z>

> diff --git a/pkgs/by-name/pl/playit/package.nix b/pkgs/by-name/pl/playit/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +  cargoBuildFlags = [
> +    "--workspace"
> +    "--exclude"
> +    "playitd-tray" # Only works on Windows and macOS
> +  ];
> +
> +  strictDeps = true;

```suggestion

```

`buildRustPackage` sets this by default
