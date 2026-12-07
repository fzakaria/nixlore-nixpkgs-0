From: "rcx2135" <rcx2135@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _9oclock: init at 0.1.2
Date: Mon, 07 Dec 2026 19:48:29 +0000
Message-ID: <598885.rc4831070526@nixpkgs.nixlore.dev>
In-Reply-To: <598885.rc4830832437@nixpkgs.nixlore.dev>
References: <598885@nixpkgs.nixlore.dev> <598885.rc4830832437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598885#discussion_r4831070526
X-GitHub-Login: rcx2135
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_9/_9oclock/package.nix b/pkgs/by-name/_9/_9oclock/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 build/9oclock -t $out/bin
> +    runHook postInstall
> +  '';
> +

program doesn't allow for it yet as there's no version flag, i'll add it in a later release.
