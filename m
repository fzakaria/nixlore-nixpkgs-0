From: "spacedentist" <spacedentist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: init at 3.7.5
Date: Sat, 20 Dec 2025 08:15:18 +0000
Message-ID: <470084.rc2636928158@nixpkgs.nixlore.dev>
In-Reply-To: <470084.rc2635901873@nixpkgs.nixlore.dev>
References: <470084@nixpkgs.nixlore.dev> <470084.rc2635901873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470084#discussion_r2636928158
X-GitHub-Login: spacedentist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-shell/package.nix b/pkgs/by-name/no/noctalia-shell/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    rm -R $out/share/noctalia-shell/Bin/dev
> +  '';
> +
> +  preFixup = ''
> +    qtWrapperArgs+=(
> +      --prefix PATH : ${lib.makeBinPath runtimeDeps}
> +      --add-flags "-p $out/share/noctalia-shell"
> +      ${if giTypelibPath != null then "--prefix GI_TYPELIB_PATH : ${giTypelibPath}" else ""}

Done
