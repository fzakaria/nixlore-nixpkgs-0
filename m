From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigsum: unpin buildGo125Module
Date: Tue, 01 Sep 2026 14:24:31 +0000
Message-ID: <558796.rc3905098767@nixpkgs.nixlore.dev>
In-Reply-To: <558796.rc3905010049@nixpkgs.nixlore.dev>
References: <558796@nixpkgs.nixlore.dev> <558796.rc3905010049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558796#discussion_r3905098767
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sigsum/package.nix b/pkgs/by-name/si/sigsum/package.nix
> @@ -19,6 +20,22 @@ buildGo125Module (finalAttrs: {
>      hash = "sha256-ZiU5eEI2pKknpjc3HU9EqQu6u1ZD/N7sOD0DyTma0/g=";
>    };
>  
> +  # FIXME: remove in next release
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/sigsum/sigsum-go/commit/f96375480607612154814e0442b3428696cf35f5.patch";

Ah certainly, I've totally forgotten it. Updated.
