From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Thu, 22 Oct 2026 02:01:11 +0000
Message-ID: <574002.rc4343838055@nixpkgs.nixlore.dev>
In-Reply-To: <574002.patch.524c06c03ce1@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev> <574002.patch.524c06c03ce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#discussion_r4343838055
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/swift.section.md b/doc/languages-frameworks/swift.section.md
> @@ -246,6 +246,46 @@ To disable the SwiftPM install phase, include the following in your derivation:
> [...]
> +```nix
> +{
> +  # For `darwin.xcode-macros`
> +  buildPhase = ''
> +    runHook preBuild
> +    swiftc \
> +      -plugin-path ${darwin.xcode-macros}/lib/swift/host/plugins \
> +      *.swift

missing \
