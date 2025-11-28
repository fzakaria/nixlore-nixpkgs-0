From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kani: init at 0.67.0
Date: Fri, 28 Nov 2025 23:08:00 +0000
Message-ID: <465718.rc2572641206@nixpkgs.nixlore.dev>
In-Reply-To: <465718.patch.c329ef2ad665@nixpkgs.nixlore.dev>
References: <465718@nixpkgs.nixlore.dev> <465718.patch.c329ef2ad665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465718#discussion_r2572641206
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kani/package.nix b/pkgs/by-name/ka/kani/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    for file in $out/bin/* ; do
> +      wrapProgram $file --set NIX_CC $NIX_CC --prefix PATH : ${lib.makeBinPath [ patchelf ]}
> +    done
> +  '';
> +
> +  meta = rec {
> +    description = "Kani Rust Verifier";
> +    longDescription = "A bit-precise model checker for Rust";

```suggestion
    description = "A bit-precise model checker for Rust";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
