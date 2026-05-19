From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] taisei: on darwin now!
Date: Tue, 19 May 2026 14:01:24 +0000
Message-ID: <521761.rc3266889954@nixpkgs.nixlore.dev>
In-Reply-To: <521761.rc3266436226@nixpkgs.nixlore.dev>
References: <521761@nixpkgs.nixlore.dev> <521761.rc3266436226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521761#discussion_r3266889954
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opusfile/package.nix b/pkgs/by-name/op/opusfile/package.nix
> @@ -20,9 +20,11 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [
>      openssl
> +  ];
> +  propagatedBuildInputs = [
>      libogg

```console
In file included from ../src/audio/stream/stream_opus.c:14:
/nix/store/czc0rll4jq2z6s8kab7js0ypfcgv9wzs-opusfile-0.12-dev/include/opus/opusfile.h:109:11: fatal error: 'ogg/ogg.h' file not found
  109 | # include <ogg/ogg.h>
      |           ^~~~~~~~~~~
1 error generated.
```
