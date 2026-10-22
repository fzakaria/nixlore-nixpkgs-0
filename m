From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: 6.4.0 -> 6.4.2
Date: Thu, 22 Oct 2026 03:26:31 +0000
Message-ID: <577150.rc4344252328@nixpkgs.nixlore.dev>
In-Reply-To: <577150.rc4344080810@nixpkgs.nixlore.dev>
References: <577150@nixpkgs.nixlore.dev> <577150.rc4344080810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577150#discussion_r4344252328
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/swift.section.md b/doc/languages-frameworks/swift.section.md
> @@ -246,6 +246,46 @@ To disable the SwiftPM install phase, include the following in your derivation:
>  { dontUseSwiftpmInstall = true; }
>  ```
>  
> +## Swift Macros {#ssec-swift-macros}
> +
> +Nixpkgs includes the stdlib macros (ObservationMacros and SwiftMacros) and FoundationMacros in the toolchain.
> +Packages that need macros for Apple frameworks on Darwin have two options:
> +- `open-apple-macros` provides open-source implementations of FoundationModelsMacros and SwiftUIMacros; or

I made both changes in https://github.com/NixOS/nixpkgs/pull/577170.
