From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfenv: init at 3.0.0
Date: Fri, 10 Apr 2026 16:12:02 +0000
Message-ID: <505660.rc3065438470@nixpkgs.nixlore.dev>
In-Reply-To: <505660.rc3065422584@nixpkgs.nixlore.dev>
References: <505660@nixpkgs.nixlore.dev> <505660.rc3065422584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505660#discussion_r3065438470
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

No problem, will change. 
Can you please point me to a good example that would align with the path that would be used in such scenarios? @SuperSandro2000
