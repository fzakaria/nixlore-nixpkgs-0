From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onetbb: 2022.2.0 -> 2022.3.0
Date: Fri, 07 Nov 2025 17:53:40 +0000
Message-ID: <459384.c3503948811@nixpkgs.nixlore.dev>
In-Reply-To: <459384@nixpkgs.nixlore.dev>
References: <459384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459384#issuecomment-3503948811
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interested in this version bump due to fixing warnings and compiling with -Werror on gcc 15
```
       > /nix/store/vz85xdig0c4l2cm3ki2q0mmygwdv9fbp-gcc-15.2.0/include/c++/15.2.0/bits/new_allocator.h:198:11: error: array subscript 2 is outside array bounds of 'StaticSharedCountingAllocator<std::allocator<tbb::detail::d2::list_node<long unsigned int> > >::value_type [1]' {aka 'tbb::detail::d2::list_node<long unsigned int> [1]'} [-Werror=array-bounds=]
       >   198 |         { __p->~_Up(); }
       >       |           ^~~
       > compilation terminated due to -Wfatal-errors.
       > cc1plus: all warnings being treated as errors
```
