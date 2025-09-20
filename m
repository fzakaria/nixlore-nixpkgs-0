From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Some CMake v4 fixes
Date: Sat, 20 Sep 2025 22:18:50 +0000
Message-ID: <444660.rc2365852753@nixpkgs.nixlore.dev>
In-Reply-To: <444660.rc2365688398@nixpkgs.nixlore.dev>
References: <444660@nixpkgs.nixlore.dev> <444660.rc2365688398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444660#discussion_r2365852753
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thrift/package.nix b/pkgs/by-name/th/thrift/package.nix
> @@ -111,31 +76,6 @@ stdenv.mkDerivation rec {
> [...]
> -    "TServerIntegrationTest"
> -    "processor"
> -    "TNonblockingServerTest"
> -    "TNonblockingSSLServerTest"
> -    "StressTest"
> -    "StressTestConcurrent"
> -    "StressTestNonBlocking"
> -  ];

This commit is from https://github.com/NixOS/nixpkgs/pull/374710

So yes @DaGenix said this was tested on sandboxed darwin. I did not double check that.
