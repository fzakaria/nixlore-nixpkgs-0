From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-plugins: init at 0.2.3
Date: Mon, 03 Nov 2025 14:22:25 +0000
Message-ID: <443828.rc2486659404@nixpkgs.nixlore.dev>
In-Reply-To: <443828.r3411266449@nixpkgs.nixlore.dev>
References: <443828@nixpkgs.nixlore.dev> <443828.r3411266449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443828#discussion_r2486659404
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-tabs/package.nix b/pkgs/by-name/md/mdbook-tabs/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "mdbook-plugins";
> +    rev = "v${version}";
> +    hash = "sha256-IyIUJH5pbuvDarQf7yvrStMIb5HdimudYF+Tq/+OtvY=";
> +  };
> +
> +  cargoHash = "sha256-/UM85Lhq52MFTjczPRuXENPJOQkjiHLWGPPW/VD9kBQ=";
> +
> +  nativeBuildInputs = [

no need for perl if we add png-config and openssl along with `env.OPENSSL_NO_VENDOR = true;`
