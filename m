From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifi: mark as deprecated
Date: Wed, 21 Oct 2026 19:38:15 +0000
Message-ID: <576967.rc4341147110@nixpkgs.nixlore.dev>
In-Reply-To: <576967.patch.87db73a37a94@nixpkgs.nixlore.dev>
References: <576967@nixpkgs.nixlore.dev> <576967.patch.87db73a37a94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576967#discussion_r4341147110
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unifi/package.nix b/pkgs/by-name/un/unifi/package.nix
> @@ -9,58 +9,67 @@
>    jdk25_headless,
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> -  pname = "unifi-controller";
> -  version = "10.6.106";
> +lib.warnOnInstantiate

not 1000% sure this is the correct thing to do, i'm open to suggestions!
