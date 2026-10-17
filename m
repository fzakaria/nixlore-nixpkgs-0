From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Sat, 17 Oct 2026 19:00:20 +0000
Message-ID: <574002.rc4304047487@nixpkgs.nixlore.dev>
In-Reply-To: <574002.patch.8cff2ac94484@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev> <574002.patch.8cff2ac94484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#discussion_r4304047487
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-lmdb/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-lmdb/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    homepage = "https://github.com/swiftlang/swift-tools-protocols";
> +    description = "Support types used by the Swift toolchain";
> +    platforms = lib.platforms.darwin ++ lib.platforms.linux;
> +    license = lib.licenses.asl20;

https://github.com/swiftlang/swift-lmdb/blob/swift-6.4.0-RELEASE/libraries/liblmdb/LICENSE ?
