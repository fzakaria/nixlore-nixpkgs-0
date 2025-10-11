From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] swiftPackages.*: 5.8 -> 5.10.1
Date: Sat, 11 Oct 2025 20:48:59 +0000
Message-ID: <447292.rc2423127179@nixpkgs.nixlore.dev>
In-Reply-To: <447292.patch.483fd74afca4@nixpkgs.nixlore.dev>
References: <447292@nixpkgs.nixlore.dev> <447292.patch.483fd74afca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447292#discussion_r2423127179
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/swiftpm/patches/disable-xctest.patch b/pkgs/development/compilers/swift/swiftpm/patches/disable-xctest.patch
> @@ -3,35 +3,12 @@ command-line runner available, so disable support.
> [...]
> -@@ -134,6 +137,7 @@ do {
> -     exit(1)
> - }
> - 
> -+#endif // nix
> - #else
> - 
> - #if os(Windows)

Do we know what happened with this code? Are we confident removing it isn’t going to break anything? (I’m fine with a shrug as an answer, since it’s probably not load‐bearing and we’re throwing this stuff out next release anyway. Just checking if you happen to know.)
