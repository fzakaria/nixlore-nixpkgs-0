From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcs: 5.42.0 -> 5.63.0
Date: Tue, 24 Nov 2026 00:15:19 +0000
Message-ID: <591872.rc4673798990@nixpkgs.nixlore.dev>
In-Reply-To: <591872.rc4672910984@nixpkgs.nixlore.dev>
References: <591872@nixpkgs.nixlore.dev> <591872.rc4672910984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591872#discussion_r4673798990
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcs/package.nix b/pkgs/by-name/gc/gcs/package.nix
> @@ -4,68 +4,75 @@
> [...]
> +    in
> +    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
> +
>    installPhase = ''
>      runHook preInstall
>      install -Dm755 $GOPATH/bin/gcs -t $out/bin
>      runHook postInstall
>    '';

Alright, I guess we can keep it as is.
