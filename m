From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwhois: fix build with gcc15
Date: Fri, 17 Apr 2026 09:05:24 +0000
Message-ID: <508021.rc3099056224@nixpkgs.nixlore.dev>
In-Reply-To: <508021.rc3072784282@nixpkgs.nixlore.dev>
References: <508021@nixpkgs.nixlore.dev> <508021.rc3072784282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508021#discussion_r3099056224
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jw/jwhois/package.nix b/pkgs/by-name/jw/jwhois/package.nix
> @@ -17,6 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
>    patches = [
>      ./connect.patch
>      ./service-name.patch
> +    # https://src.fedoraproject.org/rpms/jwhois/raw/422e2326397c7a48df61acb8ef649864a874272b/f/jwhois-4.0-gcc15-fix.patch
> +    ./fix-gcc15.patch

Yes, I have no idea why I chose to vendor it 😸
