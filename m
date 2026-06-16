From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfoam: init at 2512
Date: Tue, 16 Jun 2026 17:14:08 +0000
Message-ID: <524003.rc3422666506@nixpkgs.nixlore.dev>
In-Reply-To: <524003.patch.f5686315ecfe@nixpkgs.nixlore.dev>
References: <524003@nixpkgs.nixlore.dev> <524003.patch.f5686315ecfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524003#discussion_r3422666506
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfoam/package.nix b/pkgs/by-name/op/openfoam/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +          "
> +      done
> +    }
> +
> +    mkdir -p "$out/bin"
> +
> +    wrapDir "$OUT_DIR/bin"
> +    wrapDir "$OUT_DIR/platforms/linux64GccDPInt32Opt/bin"

This is linux-specific. Do we know the mapping for other platforms?
