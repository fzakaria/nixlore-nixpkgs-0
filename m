From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] contour: 0.6.3.8249 -> 0.7.0.8982, libunicode: 0.9.0 -> 0.9.3
Date: Sat, 03 Oct 2026 16:43:13 +0000
Message-ID: <569719.c5971203948@nixpkgs.nixlore.dev>
In-Reply-To: <569719@nixpkgs.nixlore.dev>
References: <569719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569719#issuecomment-5971203948
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`contour` doesn't build on darwin rn anyway due to the patch, so I'm not too worried about fixing it in this PR.

New error is below:
```
-- Performing Test CONTOUR_HAS_STOP_TOKEN - Failed
-- Performing Test CONTOUR_HAS_STOP_TOKEN_WHEN_EXPERIMENTAL
-- Performing Test CONTOUR_HAS_STOP_TOKEN_WHEN_EXPERIMENTAL - Failed
CMake Error at CMakeLists.txt:127 (message):
  coro requires C++20 <stop_token> (__cpp_lib_jthread), which this standard
  library does not provide even with -fexperimental-library.  Use libstdc++
  11+, libc++ 18+, or MSVC STL -- or add the minimal fallback that
  src/coro/Cancellation.hpp describes.
```
