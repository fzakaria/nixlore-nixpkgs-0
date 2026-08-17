From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millennium: init at 3.6.2
Date: Mon, 17 Aug 2026 11:17:19 +0000
Message-ID: <538226.rc3795870678@nixpkgs.nixlore.dev>
In-Reply-To: <538226.patch.4e6076943313@nixpkgs.nixlore.dev>
References: <538226@nixpkgs.nixlore.dev> <538226.patch.4e6076943313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538226#discussion_r3795870678
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/package.nix b/pkgs/by-name/mi/millennium/package.nix
> @@ -0,0 +1,178 @@
> [...]
> +
> +    buildPhase = ''
> +      bun install --frozen-lockfile
> +    '';
> +
> +    installPhase = ''
> +      mkdir -p $out/src
> +      cp -a . "$out/src/typescript"

Does this include the actual source code in the FOD? Is there a way to maybe not do that? I think we have some bun2nix tooling now?
