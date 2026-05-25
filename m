From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfs: init at 1.0.0-alpha.94
Date: Mon, 25 May 2026 02:27:51 +0000
Message-ID: <516598.rc3295796991@nixpkgs.nixlore.dev>
In-Reply-To: <516598.patch.a24759cc0a7f@nixpkgs.nixlore.dev>
References: <516598@nixpkgs.nixlore.dev> <516598.patch.a24759cc0a7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516598#discussion_r3295796991
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustfs/package.nix b/pkgs/by-name/ru/rustfs/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    protobuf
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    systemd

I do not see a systemd-sys crate that would use that and @MarcelCoding in #523840 did not require it.
