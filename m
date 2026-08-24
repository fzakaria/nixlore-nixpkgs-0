From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grayjay: 17 -> 18
Date: Mon, 24 Aug 2026 16:26:53 +0000
Message-ID: <498220.rc3845417264@nixpkgs.nixlore.dev>
In-Reply-To: <498220.patch.7dcbd2e62138@nixpkgs.nixlore.dev>
References: <498220@nixpkgs.nixlore.dev> <498220.patch.7dcbd2e62138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498220#discussion_r3845417264
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
> @@ -148,8 +159,8 @@ buildDotnetModule (finalAttrs: {
>      ln -s ${getLibrary libsodium "sodium"} $out/lib/grayjay/libsodium.so
>      ln -s ${getLibrary sqlite "sqlite3"} $out/lib/grayjay/libe_sqlite3.so
>  
> -    # CEF is still vendored for now
> -    chmod +x $out/lib/grayjay/cef/dotcefnative
> +    # CEF unvendored

```suggestion
    # CEF unvendored in preBuild
```
