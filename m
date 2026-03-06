From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-arc: init at 0.2.0
Date: Fri, 06 Mar 2026 19:09:50 +0000
Message-ID: <497273.rc2897396841@nixpkgs.nixlore.dev>
In-Reply-To: <497273.patch.5426b41c3ac3@nixpkgs.nixlore.dev>
References: <497273@nixpkgs.nixlore.dev> <497273.patch.5426b41c3ac3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497273#discussion_r2897396841
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-arc/package.nix b/pkgs/by-name/ca/cargo-arc/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-b6l9KIDM0V0DDXM5Q79w2ZAHg0nWnlphUdnJyzv3M4Q=";
> +  };
> +
> +  cargoHash = "sha256-NNI1H96sMbGzxkXtvFIXxtPB6XNoPB2Ns4czmG+NGiE=";
> +
> +  checkFlags = [
> +    # Tries to create temp dir

What's wrong with tmpdir?
