From: "eana" <eana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] context-mode: init at 1.0.143
Date: Fri, 12 Jun 2026 10:03:30 +0000
Message-ID: <524065.rc3402422577@nixpkgs.nixlore.dev>
In-Reply-To: <524065.rc3374895667@nixpkgs.nixlore.dev>
References: <524065@nixpkgs.nixlore.dev> <524065.rc3374895667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524065#discussion_r3402422577
X-GitHub-Login: eana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/context-mode/package.nix b/pkgs/by-name/co/context-mode/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    # The npm tarball unpacks into "package/" and unpackPhase cds into it,
> +    # so the working directory here is already the package root.
> +    mkdir -p $out/lib/context-mode
> +    cp -r . $out/lib/context-mode/

If I misunderstood your comment, I am happy to adjust.
