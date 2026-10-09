From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photoprism: 260728-bbde8f452 -> 260919-28c46a116
Date: Fri, 09 Oct 2026 20:48:22 +0000
Message-ID: <565342.rc4234424937@nixpkgs.nixlore.dev>
In-Reply-To: <565342@nixpkgs.nixlore.dev>
References: <565342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565342#discussion_r4234424937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photoprism/models.nix b/pkgs/by-name/ph/photoprism/models.nix
> @@ -0,0 +1,49 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    runHook postInstall
> +  '';
> +

What are you trying to achieve here? Maybe we use dontInstall if things are broken?
