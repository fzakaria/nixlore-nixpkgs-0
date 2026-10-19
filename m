From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fluffychat: 2.9.4 -> 2.11.1
Date: Mon, 19 Oct 2026 14:46:58 +0000
Message-ID: <575985.rc4315224102@nixpkgs.nixlore.dev>
In-Reply-To: <575985.patch.a8926e7db5e5@nixpkgs.nixlore.dev>
References: <575985@nixpkgs.nixlore.dev> <575985.patch.a8926e7db5e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575985#discussion_r4315224102
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/flutter-secure-storage-linux/default.nix b/pkgs/development/compilers/dart/package-source-builders/flutter-secure-storage-linux/default.nix
> @@ -14,6 +16,11 @@ stdenv.mkDerivation {
>    propagatedBuildInputs = [
>      libsecret
>      jsoncpp
> +
> +    # hack: these are dependencies of libsecret and ideally shouldn't be here,
> +    #       but they're currently required for dumb nix reasons

Would be better to briefly describe those reasons, even if dumb
