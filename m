From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal2nix-unstable: use correct output on Darwin
Date: Mon, 22 Sep 2025 11:28:57 +0000
Message-ID: <445097.c3318408339@nixpkgs.nixlore.dev>
In-Reply-To: <445097@nixpkgs.nixlore.dev>
References: <445097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445097#issuecomment-3318408339
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

toml11:

```
In file included from /private/tmp/nix-build-toml11-4.4.0.drv-0/source/tests/test_comments.cpp:4:
In file included from /private/tmp/nix-build-toml11-4.4.0.drv-0/source/include/toml.hpp:40:
In file included from /private/tmp/nix-build-toml11-4.4.0.drv-0/source/include/toml11/literal.hpp:4:
/private/tmp/nix-build-toml11-4.4.0.drv-0/source/include/toml11/fwd/literal_fwd.hpp:22:26: error: identifier '_toml' preceded by whitespace in a literal operat>
   22 | ::toml::value operator"" _toml(const char* str, std::size_t len);
      |               ~~~~~~~~~~~^~~~~
      |               operator""_toml
In file included from /private/tmp/nix-build-toml11-4.4.0.drv-0/source/tests/test_comments.cpp:4:
In file included from /private/tmp/nix-build-toml11-4.4.0.drv-0/source/include/toml.hpp:40:
In file included from /private/tmp/nix-build-toml11-4.4.0.drv-0/source/include/toml11/literal.hpp:7:
/private/tmp/nix-build-toml11-4.4.0.drv-0/source/include/toml11/impl/literal_impl.hpp:118:12: error: identifier '_toml' preceded by whitespace in a literal ope>
  118 | operator"" _toml(const char* str, std::size_t len)
      | ~~~~~~~~~~~^~~~~
      | operator""_toml
2 errors generated.
make[2]: *** [tests/CMakeFiles/test_comments.dir/build.make:79: tests/CMakeFiles/test_comments.dir/test_comments.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1220: tests/CMakeFiles/test_comments.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
2 warnings generated.
[  9%] Linking CXX executable toml11_encoder
[  9%] Built target toml11_encoder
make: *** [Makefile:146: all] Error 2
```
