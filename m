From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfenv: init at 3.0.0
Date: Fri, 10 Apr 2026 16:20:22 +0000
Message-ID: <505660.rc3065482159@nixpkgs.nixlore.dev>
In-Reply-To: <505660.rc3065422584@nixpkgs.nixlore.dev>
References: <505660@nixpkgs.nixlore.dev> <505660.rc3065422584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505660#discussion_r3065482159
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tfenv/package.nix b/pkgs/by-name/tf/tfenv/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +    mkdir -p $out/bin $out/lib $out/libexec $out/share
> +
> +    cp -r lib/* $out/lib/
> +    cp -r libexec/* $out/libexec/
> +    cp -r share/* $out/share/
> +
> +    install -m0644 CHANGELOG.md $out/CHANGELOG.md

Doing a draft pr quickly. I see what you've meant by `clash with others` 🤦🏻
