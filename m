From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfs: init at 1.0.0-alpha.94
Date: Mon, 25 May 2026 02:34:07 +0000
Message-ID: <516598.rc3295808449@nixpkgs.nixlore.dev>
In-Reply-To: <516598.patch.a24759cc0a7f@nixpkgs.nixlore.dev>
References: <516598@nixpkgs.nixlore.dev> <516598.patch.a24759cc0a7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516598#discussion_r3295808449
X-GitHub-Login: SuperSandro2000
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

Other than for generating certs I do not see a reason for openssl as they are using rustls https://github.com/search?q=repo%3Arustfs%2Frustfs%20openssl&type=code
