From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilypond: enable structuredAttrs
Date: Thu, 27 Aug 2026 12:55:42 +0000
Message-ID: <557022.c5439442697@nixpkgs.nixlore.dev>
In-Reply-To: <557022@nixpkgs.nixlore.dev>
References: <557022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557022#issuecomment-5439442697
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

will let folks know in staging room on matrix
```
/nix/var/nix/builds/nix-66366-1028879535/tcl8.6.16/unix/tclUnixNotfy.c
/nix/var/nix/builds/nix-66366-1028879535/tcl8.6.16/unix/tclUnixTime.c:192:2: error: Wide high-resolution clicks not implemented on this platform
  192 | #error Wide high-resolution clicks not implemented on this platform
      |  ^
/nix/var/nix/builds/nix-66366-1028879535/tcl8.6.16/unix/tclUnixTime.c:239:2: error: Wide high-resolution clicks not implemented on this platform
  239 | #error Wide high-resolution clicks not implemented on this platform
      |  ^
/nix/var/nix/builds/nix-66366-1028879535/tcl8.6.16/unix/tclUnixTime.c:286:2: error: Wide high-resolution clicks not implemented on this platform
  286 | #error Wide high-resolution clicks not implemented on this platform
      |  ^
3 errors generated.
make: *** [Makefile:1591: tclUnixTime.o] Error 1
make: *** Waiting for unfinished jobs....
error: Cannot build '/nix/store/97i7c0xy2gsb5ilm4vlh87cs713scj82-tcl-8.6.16.drv
```
