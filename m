From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quaver: init at 1.7.2.0
Date: Fri, 13 Mar 2026 20:50:56 +0000
Message-ID: <497714.rc2933706968@nixpkgs.nixlore.dev>
In-Reply-To: <497714.patch.03a94c158b6f@nixpkgs.nixlore.dev>
References: <497714@nixpkgs.nixlore.dev> <497714.patch.03a94c158b6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497714#discussion_r2933706968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quaver/package.nix b/pkgs/by-name/qu/quaver/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +        Quaver.API Quaver.Dependencies Quaver.Resources Wobble
> +    '';
> +    hash = "sha256-vGPwck/QwcE3XMf+FTnHnz3dA0ZUEm5s6TqyckopSGI=";
> +  };
> +
> +  patches = [
> +    # Put data in a writable location (XDG_DATA_HOME or ~/.local/share) instead of the installation directory
> +    ./writable-path.patch

Would be good to upstream this
