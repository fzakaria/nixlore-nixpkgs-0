From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Fri, 20 Nov 2026 13:14:04 +0000
Message-ID: <583190.rc4642853178@nixpkgs.nixlore.dev>
In-Reply-To: <583190.patch.dfcd43e0b01b@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.patch.dfcd43e0b01b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4642853178
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum-examples/package.nix b/pkgs/by-name/ma/magnum-examples/package.nix
> @@ -0,0 +1,218 @@
> [...]
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Examples for the Magnum C++11 graphics engine";
> +    homepage = "https://github.com/mosra/magnum-examples";
> +    license = licenses.mit;
> +    platforms = platforms.all;

```suggestion
  meta = {
    description = "Examples for the Magnum C++11 graphics engine";
    homepage = "https://github.com/mosra/magnum-examples";
    license = lib.licenses.mit;
    maintainers = [ lib.maintainers.arntanguy ];
    platforms = lib.platforms.unix ++ lib.platforms.windows;
```
