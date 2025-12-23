From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crosstool-ng: init at 1.28.0
Date: Tue, 23 Dec 2025 04:51:34 +0000
Message-ID: <473480.rc2641922874@nixpkgs.nixlore.dev>
In-Reply-To: <473480.patch.0a8f90efb2a3@nixpkgs.nixlore.dev>
References: <473480@nixpkgs.nixlore.dev> <473480.patch.0a8f90efb2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473480#discussion_r2641922874
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crosstool-ng/package.nix b/pkgs/by-name/cr/crosstool-ng/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  '';
> +
> +  # binutils interfere with code signing on darwin
> +  dontStrip = stdenv.hostPlatform.isDarwin;
> +
> +  meta = {
> +    homepage = "https://crosstool-ng.github.io/";
> +    description = "A versatile (cross-)toolchain generator";

```suggestion
    description = "Versatile (cross-)toolchain generator";
```
