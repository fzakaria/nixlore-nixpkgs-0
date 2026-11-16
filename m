From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libserial: init at 1.0.0-unstable-2025-09-02
Date: Mon, 16 Nov 2026 11:33:22 +0000
Message-ID: <570031.rc4585188168@nixpkgs.nixlore.dev>
In-Reply-To: <570031.r5919272932@nixpkgs.nixlore.dev>
References: <570031@nixpkgs.nixlore.dev> <570031.r5919272932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570031#discussion_r4585188168
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libserial/include-cstdint.patch b/pkgs/by-name/li/libserial/include-cstdint.patch
> @@ -0,0 +1,12 @@
> [...]
> +index 4f05bd5..88dca0b 100644
> +--- a/src/libserial/SerialPortConstants.h
> ++++ b/src/libserial/SerialPortConstants.h
> +@@ -33,6 +33,7 @@
> +
> + #pragma once
> +
> ++#include <cstdint>

Is this an issue at upstream too? This issue should be raised there.
