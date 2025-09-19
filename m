From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grooveauthor: init at 1.1.3
Date: Fri, 19 Sep 2025 16:59:14 +0000
Message-ID: <443511.rc2363658008@nixpkgs.nixlore.dev>
In-Reply-To: <443511.rc2353213730@nixpkgs.nixlore.dev>
References: <443511@nixpkgs.nixlore.dev> <443511.rc2353213730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443511#discussion_r2363658008
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grooveauthor-bin/package.nix b/pkgs/by-name/gr/grooveauthor-bin/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin $out/share/icons/hicolor/scalable/apps
> +    rm grooveauthor/GrooveAuthor.desktop
> +    mv grooveauthor/Icon.svg $out/share/icons/hicolor/scalable/apps/GrooveAuthor.svg
> +    mv grooveauthor $out/opt
> +    makeWrapper $out/opt/GrooveAuthor $out/bin/GrooveAuthor \

Thanks, fixed.
