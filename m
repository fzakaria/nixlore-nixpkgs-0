From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] x2t: update to 9.1.0
Date: Sun, 16 Nov 2025 16:38:01 +0000
Message-ID: <462253.rc2532070472@nixpkgs.nixlore.dev>
In-Reply-To: <462253.patch.d8388416d0c6@nixpkgs.nixlore.dev>
References: <462253@nixpkgs.nixlore.dev> <462253.patch.d8388416d0c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462253#discussion_r2532070472
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/x2/x2t/ofdfile-test.patch b/pkgs/by-name/x2/x2t/ofdfile-test.patch
> @@ -0,0 +1,10 @@
> +diff --git a/OFDFile/test/main.cpp b/OFDFile/test/main.cpp
> +index 92189f10ff..7aff6df96f 100644
> +--- a/OFDFile/test/main.cpp
> ++++ b/OFDFile/test/main.cpp
> +@@ -1,4 +1,4 @@
> +-#include "../OfdFile.h"
> ++#include "../OFDFile.h"

I don't have any real clue about stuff like that, but should be try to upstream things like that?
