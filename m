From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: put SYCL headers on the clang++ command line
Date: Wed, 11 Nov 2026 10:58:41 +0000
Message-ID: <583926.c6793998266@nixpkgs.nixlore.dev>
In-Reply-To: <583926@nixpkgs.nixlore.dev>
References: <583926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583926#issuecomment-6793998266
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't had the time for a closer look yet, but I concur with @recutita .

I believe the cleanest solution may actually be a small PR upstream, to have it resolve a path specified at build time (like adding a `SYCL_INSTALL_INCLUDE_DIR` akin to `CLANG_RESOURCE_DIR`) and drop the `extraPackages` part as well, in favor of that, though I'm not sure on the details yet
