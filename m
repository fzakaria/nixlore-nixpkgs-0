From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Mon, 22 Sep 2025 18:02:43 +0000
Message-ID: <444470.rc2369681360@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2369356673@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2369356673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2369681360
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/cygwin/newlib-cygwin/store-tls-pointer-in-win32-tls.patch b/pkgs/os-specific/cygwin/newlib-cygwin/store-tls-pointer-in-win32-tls.patch

Actually

1. https://inbox.sourceware.org/cygwin-developers/vrit4koda82w.fsf@gmail.com/ this is the same message in the other upstream mailing list viewer
2. https://inbox.sourceware.org/cygwin-developers/vrit4koda82w.fsf@gmail.com/raw this is the raw message (just append `/raw`)

you can `fetchpatch` that instead!
