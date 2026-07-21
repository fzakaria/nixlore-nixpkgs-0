From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dtach: 0.9 -> 0.9-unstable-2025-06-20 (and adopt)
Date: Tue, 21 Jul 2026 18:53:37 +0000
Message-ID: <491583.rc3624890683@nixpkgs.nixlore.dev>
In-Reply-To: <491583.rc3624182884@nixpkgs.nixlore.dev>
References: <491583@nixpkgs.nixlore.dev> <491583.rc3624182884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491583#discussion_r3624890683
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dtach/package.nix b/pkgs/by-name/dt/dtach/package.nix
> @@ -1,31 +1,31 @@
> [...]
> +    runHook preInstall
> +
> +    install -D dtach $out/bin/dtach
> +
> +    runHook postInstall
>    '';
>  
> +  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };

Thank you.
