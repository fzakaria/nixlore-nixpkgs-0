From: "Aceroph" <Aceroph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eiffel-studio-bin: init into 19.05
Date: Wed, 05 Aug 2026 01:01:23 +0000
Message-ID: <438978.rc3717211699@nixpkgs.nixlore.dev>
In-Reply-To: <438978.rc3633706557@nixpkgs.nixlore.dev>
References: <438978@nixpkgs.nixlore.dev> <438978.rc3633706557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438978#discussion_r3717211699
X-GitHub-Login: Aceroph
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

sorry for the late reply, we can close this PR

i do not plan on using a newer version of the IDE (which might use gtk3 or later) because it is unfree software and i do not plan on porting  it to gtk3+

i think i made a flake for it elsewhere, but i understand that gtk2 is antique and deprecated
