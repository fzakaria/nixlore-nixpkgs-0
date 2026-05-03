From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add shadow and shadowtools (local discrete-event network simulator)
Date: Sun, 03 May 2026 02:15:41 +0000
Message-ID: <511525.rc3177502128@nixpkgs.nixlore.dev>
In-Reply-To: <511525.rc3112753097@nixpkgs.nixlore.dev>
References: <511525@nixpkgs.nixlore.dev> <511525.rc3112753097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511525#discussion_r3177502128
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadow-network-simulator/package.nix b/pkgs/by-name/sh/shadow-network-simulator/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  doCheck = false;
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    $out/bin/shadow --version >/dev/null
> +    runHook postInstallCheck
> +  '';

Fixed.
