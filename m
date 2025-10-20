From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icesprog: init 1.1b
Date: Mon, 20 Oct 2025 04:03:52 +0000
Message-ID: <453669.rc2443769622@nixpkgs.nixlore.dev>
In-Reply-To: <453669.rc2443725966@nixpkgs.nixlore.dev>
References: <453669@nixpkgs.nixlore.dev> <453669.rc2443725966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453669#discussion_r2443769622
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icesprog/package.nix b/pkgs/by-name/ic/icesprog/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    libusb1
> +    hidapi
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 icesprog $out/bin/icesprog

Done
