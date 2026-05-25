From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfs: init at 1.0.0-alpha.94
Date: Mon, 25 May 2026 02:43:48 +0000
Message-ID: <516598.rc3295826829@nixpkgs.nixlore.dev>
In-Reply-To: <516598.rc3295808449@nixpkgs.nixlore.dev>
References: <516598@nixpkgs.nixlore.dev> <516598.rc3295808449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516598#discussion_r3295826829
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustfs/package.nix b/pkgs/by-name/ru/rustfs/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +  nativeBuildInputs = [
> +    flatbuffers
> +    pkg-config
> +    protobuf
> +  ];
> +
> +  buildInputs = [
> +    openssl

It seems to be moving really quickly, I got errors without it and systemd when I first started packaging. But also down to support the module PR.
