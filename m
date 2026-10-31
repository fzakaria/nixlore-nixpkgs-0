From: "lethargii" <lethargii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomm: init at 0.15.2
Date: Sat, 31 Oct 2026 11:29:49 +0000
Message-ID: <581037.rc4431546638@nixpkgs.nixlore.dev>
In-Reply-To: <581037.rc4425882980@nixpkgs.nixlore.dev>
References: <581037@nixpkgs.nixlore.dev> <581037.rc4425882980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581037#discussion_r4431546638
X-GitHub-Login: lethargii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nomm/package.nix b/pkgs/by-name/no/nomm/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  '';
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    $out/bin/nomm --help
> +    runHook postInstallCheck
> +  '';

`nomm --version` does not work unfortunately
