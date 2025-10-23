From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apple-sdk_26: init at 26.0
Date: Thu, 23 Oct 2025 16:49:44 +0000
Message-ID: <454747.rc2456028838@nixpkgs.nixlore.dev>
In-Reply-To: <454747.r3371143513@nixpkgs.nixlore.dev>
References: <454747@nixpkgs.nixlore.dev> <454747.r3371143513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454747#discussion_r2456028838
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk-26-test/package.nix b/pkgs/by-name/ap/apple-sdk-26-test/package.nix
> @@ -18,6 +19,7 @@ stdenv.mkDerivation {
>  
>    buildInputs = [
>      apple-sdk_26
> +    (darwinMinVersionHook "26.0")

The commit message says:

> This should no longer run on my (15.6.1) laptop, but it does

which I guess is not true now that you amended it to use an API that actually isn’t present on the old version?
