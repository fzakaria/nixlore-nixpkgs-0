From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obscura: init at 0.1.10
Date: Tue, 21 Jul 2026 15:52:00 +0000
Message-ID: <514273.rc3623616747@nixpkgs.nixlore.dev>
In-Reply-To: <514273.patch.7af511f42fb7@nixpkgs.nixlore.dev>
References: <514273@nixpkgs.nixlore.dev> <514273.patch.7af511f42fb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514273#discussion_r3623616747
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obscura/package.nix b/pkgs/by-name/ob/obscura/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +  ];
> +
> +  # Tests SIGSEGV due to pre-built V8 library incompatibility in the sandbox

So the tests segfault, but the program works?
