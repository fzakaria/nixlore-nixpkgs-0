From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asdf-vm: 0.15.0 -> 0.18.0
Date: Thu, 11 Sep 2025 14:11:24 +0000
Message-ID: <439567.rc2341069679@nixpkgs.nixlore.dev>
In-Reply-To: <439567.rc2340741101@nixpkgs.nixlore.dev>
References: <439567@nixpkgs.nixlore.dev> <439567.rc2340741101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439567#discussion_r2341069679
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asdf-vm/package.nix b/pkgs/by-name/as/asdf-vm/package.nix
> @@ -1,96 +1,66 @@
> [...]
> +    wrapProgram $out/bin/asdf \
> +      --set ASDF_DIR $out
> 
> -    mkdir -p $out/bin
> -    makeWrapper $out/share/asdf-vm/bin/asdf $out/bin/asdf \
> -      --set ASDF_DIR $out/share/asdf-vm
> +    # Generate and install shell completions
> +    mkdir -p $out/share/completions

Good catch :)
