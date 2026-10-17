From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Sat, 17 Oct 2026 19:01:04 +0000
Message-ID: <574002.rc4304050582@nixpkgs.nixlore.dev>
In-Reply-To: <574002.patch.4b711fbb9f57@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev> <574002.patch.4b711fbb9f57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#discussion_r4304050582
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/in/indexstore-db/package.nix b/pkgs/development/compilers/swift/by-name/in/indexstore-db/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +      patchelf "''${!outputLib}/lib/libIndexStoreDB.so" \
> +        --add-rpath ${lib.escapeShellArg (lib.makeLibraryPath [ swift-lmdb ])}
> +    '';
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    homepage = "https://github.com/swiftlang/swift-tools-protocols";

Wrong url and description
