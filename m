From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] octodns: 1.15.0 -> 1.21.1
Date: Wed, 05 Aug 2026 10:39:52 +0000
Message-ID: <505165.rc3719888840@nixpkgs.nixlore.dev>
In-Reply-To: <505165.patch.05f14371ca2f@nixpkgs.nixlore.dev>
References: <505165@nixpkgs.nixlore.dev> <505165.patch.05f14371ca2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505165#discussion_r3719888840
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octodns/providers/hetzner/package.nix b/pkgs/by-name/oc/octodns/providers/hetzner/package.nix
> @@ -22,6 +23,14 @@ buildPythonPackage rec {
>      hash = "sha256-aWWT/LShHxWOfNhBr7vCeG9bA6yXEutO2NJic18szL8=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      # Update hex comparison to be case insensitive in tests
> +      url = "https://github.com/octodns/octodns-hetzner/pull/66.patch";

also here
