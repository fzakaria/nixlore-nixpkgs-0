From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mactrix: init at 0.3.0
Date: Sat, 22 Aug 2026 19:51:32 +0000
Message-ID: <504268.rc3836874815@nixpkgs.nixlore.dev>
In-Reply-To: <504268.rc3824675784@nixpkgs.nixlore.dev>
References: <504268@nixpkgs.nixlore.dev> <504268.rc3824675784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504268#discussion_r3836874815
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mactrix/package.nix b/pkgs/by-name/ma/mactrix/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/Applications
> +    cp -R Mactrix.app $out/Applications/
> +    mkdir -p $out/bin
> +    makeWrapper "/usr/bin/open" $out/bin/mactrix --add-flags "-a $out/Applications/Mactrix.app --args"

Please let me know when you are done testing.
