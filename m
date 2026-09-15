From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Tue, 15 Sep 2026 08:35:20 +0000
Message-ID: <557896.rc4013632162@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r4013632162
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/tests/swift-testing/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift/tests/swift-testing/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  installPhase = ''
> +    touch "$out"
> +  '';
> +
> +  __structuredAttrs = true;
> +
> +  meta.badPlatforms = [
> +    # This test won’t work on Darwin until XCTest is modified to work on Darwin without requiring Xcode.

Is this true? I thought Swift Testing was supposed to work fine without XCTest
