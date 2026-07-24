From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eiffel-studio-bin: init into 19.05
Date: Fri, 24 Jul 2026 15:29:07 +0000
Message-ID: <438978.rc3646446912@nixpkgs.nixlore.dev>
In-Reply-To: <438978.rc3633706557@nixpkgs.nixlore.dev>
References: <438978@nixpkgs.nixlore.dev> <438978.rc3633706557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438978#discussion_r3646446912
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eiffel-studio-bin/package.nix b/pkgs/by-name/ei/eiffel-studio-bin/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    gtk2

> is gtk3/4 backwards compatible? what if theres deprecated methods being used?

@Aceroph no [they are not even source compatible (since it breaks API)](https://docs.gtk.org/gtk3/migrating-2to3.html):

> GTK 3 is a major new version of GTK that breaks both API and ABI compared to GTK 2.x, which has remained API- and ABI-stable for a long time.
