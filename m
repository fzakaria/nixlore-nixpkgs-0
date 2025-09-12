From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckstation-unofficial: init at 0.1-9483
Date: Fri, 12 Sep 2025 03:26:10 +0000
Message-ID: <433242.c3283514799@nixpkgs.nixlore.dev>
In-Reply-To: <433242@nixpkgs.nixlore.dev>
References: <433242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433242#issuecomment-3283514799
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed both calls to `overrideAttrs` for soundtouch and discord-rpc since it's https://github.com/NixOS/nixpkgs/pull/421201#issuecomment-3025472534 discouraged within nixpkgs. 

I'm still looking into doing the same for shaderc which requires migrating the patches for building the cmake package that was in the vendored source so far I'm getting stuck on CMake errors. 

Updated to a newer release of duckstation and also updated sub-packages.
