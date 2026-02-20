From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdarr: init at 2.58.02
Date: Fri, 20 Feb 2026 10:14:01 +0000
Message-ID: <489388.rc2832432956@nixpkgs.nixlore.dev>
In-Reply-To: <489388.rc2830780477@nixpkgs.nixlore.dev>
References: <489388@nixpkgs.nixlore.dev> <489388.rc2830780477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489388#discussion_r2832432956
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/td/tdarr-server/package.nix b/pkgs/by-name/td/tdarr-server/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +          install -Dm644 $out/share/tdarr-server/public/logo''${size}.png \
> +            $out/share/icons/hicolor/''${size}x''${size}/apps/tdarr-server.png
> +        fi
> +      done
> +    fi
> +  '';
> +
> +  desktopItems = lib.optionals (stdenv.isLinux && stdenv.hostPlatform.system != "aarch64-linux") [

I, honestly don't remember. I'll swap to your suggestion and see what happens
