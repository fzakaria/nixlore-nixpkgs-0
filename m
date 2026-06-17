From: "crop2000" <crop2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kr106: init to 2.5.13
Date: Wed, 17 Jun 2026 20:17:06 +0000
Message-ID: <532108.rc3431173983@nixpkgs.nixlore.dev>
In-Reply-To: <532108.rc3428160075@nixpkgs.nixlore.dev>
References: <532108@nixpkgs.nixlore.dev> <532108.rc3428160075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532108#discussion_r3431173983
X-GitHub-Login: crop2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kr106/package.nix b/pkgs/by-name/kr/kr106/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  doInstallCheck = true;

is not applicable bin doesn't accept cli arguments
