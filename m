From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Sat, 17 Oct 2026 18:59:25 +0000
Message-ID: <574002.rc4304043789@nixpkgs.nixlore.dev>
In-Reply-To: <574002.patch.8cff2ac94484@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev> <574002.patch.8cff2ac94484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#discussion_r4304043789
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-lmdb/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-lmdb/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +      runHook postInstall
> +    '';
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    homepage = "https://github.com/swiftlang/swift-tools-protocols";

Wrong url and description?
