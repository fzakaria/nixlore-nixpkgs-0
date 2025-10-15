From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Wed, 15 Oct 2025 19:13:51 +0000
Message-ID: <452275.rc2433677591@nixpkgs.nixlore.dev>
In-Reply-To: <452275.rc2433638592@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev> <452275.rc2433638592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#discussion_r2433677591
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -1,67 +1,91 @@
> [...]
> -    mkdir -p $out/lib
> -    cp -r runtime $out/lib
> -    installShellCompletion contrib/completion/hx.{bash,fish,zsh}
> -    mkdir -p $out/share/{applications,icons/hicolor/256x256/apps}
> -    cp contrib/Helix.desktop $out/share/applications
> -    cp contrib/helix.png $out/share/icons/hicolor/256x256/apps
> -  '';
> +    propagatedBuildInputs = [

It's [done upstream](https://github.com/helix-editor/helix/blob/master/default.nix#L49). [Here](https://github.com/helix-editor/helix/pull/14247) more info. However it looked unnecessary to me too, I wanted to try without and check the runtime closure but I forgot. I'll try and I'll let you know.
