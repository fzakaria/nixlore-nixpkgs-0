From: "mhdask" <mhdask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] balatro-mod-manager: init at 0.4.0
Date: Mon, 09 Feb 2026 21:25:44 +0000
Message-ID: <488158.rc2784601804@nixpkgs.nixlore.dev>
In-Reply-To: <488158.rc2778389661@nixpkgs.nixlore.dev>
References: <488158@nixpkgs.nixlore.dev> <488158.rc2778389661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488158#discussion_r2784601804
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro-mod-manager/package.nix b/pkgs/by-name/ba/balatro-mod-manager/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    '';
> +
> +    installPhase = ''
> +      mkdir -p $out
> +      cp -r node_modules $out/
> +    '';
> +
> +    dontFixup = true;

I was looking at this package for inspiration, and noticed this note: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/op/opencode/package.nix#L68C6-L68C96

I have removed it though, and it still works :)
