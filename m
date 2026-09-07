From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn-berry: 4.14.1 -> 4.18.0
Date: Mon, 07 Sep 2026 11:16:30 +0000
Message-ID: <555729.rc3949188783@nixpkgs.nixlore.dev>
In-Reply-To: <555729.rc3949129148@nixpkgs.nixlore.dev>
References: <555729@nixpkgs.nixlore.dev> <555729.rc3949129148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555729#discussion_r3949188783
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yarn-berry/package.nix b/pkgs/by-name/ya/yarn-berry/package.nix
> @@ -35,6 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [
>      nodejs
>      yarn
> +    git

Awesome, works!
