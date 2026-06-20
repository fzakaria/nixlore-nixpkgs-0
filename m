From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfoam: init at 2512
Date: Sat, 20 Jun 2026 16:51:56 +0000
Message-ID: <524003.rc3447032875@nixpkgs.nixlore.dev>
In-Reply-To: <524003.rc3422672864@nixpkgs.nixlore.dev>
References: <524003@nixpkgs.nixlore.dev> <524003.rc3422672864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524003#discussion_r3447032875
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfoam/package.nix b/pkgs/by-name/op/openfoam/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +            source '$OUT_DIR/etc/bashrc'
> +          "
> +      done
> +    }
> +
> +    mkdir -p "$out/bin"
> +
> +    wrapDir "$OUT_DIR/bin"

Is there a way to generate them in any way? If so you can use `installShellCompletions`
