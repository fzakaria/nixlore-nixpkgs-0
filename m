From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quaver: init at 1.7.2.0
Date: Tue, 17 Mar 2026 20:49:03 +0000
Message-ID: <497714.rc2949489226@nixpkgs.nixlore.dev>
In-Reply-To: <497714.rc2933706968@nixpkgs.nixlore.dev>
References: <497714@nixpkgs.nixlore.dev> <497714.rc2933706968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497714#discussion_r2949489226
X-GitHub-Login: UlyssesZh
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

On second thought I can cache the working dir path. I opened a PR to upstream.
