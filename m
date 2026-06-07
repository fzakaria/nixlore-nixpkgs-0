From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] steelix: fix themes and grammars not being packaged
Date: Sun, 07 Jun 2026 10:21:51 +0000
Message-ID: <524953.rc3369150584@nixpkgs.nixlore.dev>
In-Reply-To: <524953.rc3367800346@nixpkgs.nixlore.dev>
References: <524953@nixpkgs.nixlore.dev> <524953.rc3367800346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524953#discussion_r3369150584
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steelix/package.nix b/pkgs/by-name/st/steelix/package.nix
> @@ -1,63 +1,81 @@
> [...]
>      owner = "mattwparas";
>      repo = "helix";
>      rev = "4d86612df48447088ef4190bf503fd54a7562aa9";
>      hash = "sha256-qAUODNxHM9K6CrRCFgfBcbqzRd+YHiWn9fEfmIzrohA=";
>    };
>  
> -  cargoHash = "sha256-6bu8sIM4So3AbnHHYbh8uu+rEB4IjMQjDgh7/AkLQs0=";
> +  steelix-unwrapped = rustPlatform.buildRustPackage (

See my comment below please
