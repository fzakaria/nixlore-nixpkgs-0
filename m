From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swtpm: 0.10.1 -> 0.10.1-unstable-2026-05-21
Date: Fri, 29 May 2026 21:46:47 +0000
Message-ID: <524592.rc3327064289@nixpkgs.nixlore.dev>
In-Reply-To: <524592.rc3308877370@nixpkgs.nixlore.dev>
References: <524592@nixpkgs.nixlore.dev> <524592.rc3308877370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524592#discussion_r3327064289
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swtpm/package.nix b/pkgs/by-name/sw/swtpm/package.nix
> @@ -84,7 +66,6 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    configureFlags = [
>      "--localstatedir=/var"
> -    "--with-gnutls"

I think it's only used for the generation of an EK. but yeah let's keep that.
