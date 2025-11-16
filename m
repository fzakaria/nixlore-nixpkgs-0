From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] x2t: update to 9.1.0
Date: Sun, 16 Nov 2025 16:48:34 +0000
Message-ID: <462253.rc2532075924@nixpkgs.nixlore.dev>
In-Reply-To: <462253.rc2532070472@nixpkgs.nixlore.dev>
References: <462253@nixpkgs.nixlore.dev> <462253.rc2532070472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462253#discussion_r2532075924
X-GitHub-Login: raboof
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

I agree that would be best, but I created some PRs (https://github.com/ONLYOFFICE/core/pulls/raboof) and they got ignored. Also I don't really have a good test setup for their build system set up, so it's a bit tricky to test them before submitting. Once they show a sign of life I'll look into upstreaming the other patches as well, though.
