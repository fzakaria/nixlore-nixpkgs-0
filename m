From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quaver: init at 1.7.2.0
Date: Wed, 18 Mar 2026 20:29:12 +0000
Message-ID: <497714.rc2956048737@nixpkgs.nixlore.dev>
In-Reply-To: <497714.rc2956034136@nixpkgs.nixlore.dev>
References: <497714@nixpkgs.nixlore.dev> <497714.rc2956034136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497714#discussion_r2956048737
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quaver/package.nix b/pkgs/by-name/qu/quaver/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    hash = "sha256-vGPwck/QwcE3XMf+FTnHnz3dA0ZUEm5s6TqyckopSGI=";
> +  };
> +
> +  patches = [
> +    # Put data in a writable location (~/.local/share) instead of the installation directory
> +    # https://github.com/Quaver/Wobble/pull/171
> +    (fetchpatch {
> +      url = "https://github.com/Quaver/Wobble/commit/3f4fee109a5b512779970e30fed63d4d0a05f39e.patch";

That's okay. Would you mind linking the documentation about the new rule?
