From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Fri, 30 Jan 2026 23:44:01 +0000
Message-ID: <458083.rc2748432300@nixpkgs.nixlore.dev>
In-Reply-To: <458083.rc2746136506@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.rc2746136506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2748432300
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -1,70 +1,234 @@
> [...]
> +
> +    mkdir -p $out/share
> +    ln -s $out/lib/tuxguitar/share/{applications,man,metainfo,mime,pixmaps} -t $out/share/
> +
> +    # See https://github.com/helge17/tuxguitar/issues/961
> +    mkdir -p $out/share/templates/.source
> +    ln -s $out/lib/tuxguitar/share/templates/ $out/share/templates/.source/tuxguitar
> +    cp /build/source/desktop/build-scripts/common-resources/common-linux/share/templates/tuxguitar.desktop $out/share/templates/

https://github.com/user-attachments/assets/dd775cc7-c0d1-4f70-91a4-0a0d5b21d41f
works as expected on kde plasma
