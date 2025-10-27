From: "leon-erd" <leon-erd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: micromamba
Date: Mon, 27 Oct 2025 20:23:03 +0000
Message-ID: <456288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456288
X-GitHub-Login: leon-erd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Try

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/310611450

### Relevant log output
```console
micromamba> building '/nix/store/wyh0iqp4cjg77b08f82sr26yshsmlwyl-micromamba-1.5.8.drv'
micromamba> Running phase: unpackPhase
micromamba> unpacking source archive /nix/store/4z3gdmp7clflf67njkn2w9vjgqhzha1i-source
micromamba> source root is source
micromamba> Running phase: patchPhase
micromamba> Running phase: updateAutotoolsGnuConfigScriptsPhase
micromamba> Running phase: configurePhase
micromamba> cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/dkswy1cdbfv3vlkivgb1f73r2axr2aqh-micromamba-1.5.8/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/dkswy1cdbfv3vlkivgb1f73r2axr2aqh-micromamba-1.5.8/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/dkswy1cdbfv3vlkivgb1f73r2axr2aqh-micromamba-1.5.8/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/dkswy1cdbfv3vlkivgb1f73r2axr2aqh-micromamba-1.5.8/share/doc/mamba -DCMAKE_INSTALL_INFODIR=/nix/store/dkswy1cdbfv3vlkivgb1f73r2axr2aqh-micromamba-1.5.8/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/dkswy1cdbfv3vlkivgb1f73r2axr2aqh-micromamba-1.5.8/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/dkswy1cdbfv3vlkivgb1f73r2axr2aqh-micromamba-1.5.8/include -DCMAKE_INSTALL_SBINDIR=/nix/store/dkswy1cdbfv3vlkivgb1f73r2axr2aqh-micromamba-1.5.8/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/dkswy1cdbfv3vlkivgb1f73r2axr2aqh-micromamba-1.5.8/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/dkswy1cdbfv3vlkivgb1f73r2axr2aqh-micromamba-1.5.8/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/dkswy1cdbfv3vlkivgb1f73r2axr2aqh-micromamba-1.5.8 -DBUILD_LIBMAMBA=ON -DBUILD_SHARED=ON -DBUILD_MICROMAMBA=ON
micromamba> -- The C compiler identification is GNU 14.3.0
micromamba> -- The CXX compiler identification is GNU 14.3.0
micromamba> -- Detecting C compiler ABI info
micromamba> -- Detecting C compiler ABI info - done
micromamba> -- Check for working C compiler: /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/gcc - skipped
micromamba> -- Detecting C compile features
micromamba> -- Detecting C compile features - done
micromamba> -- Detecting CXX compiler ABI info
micromamba> -- Detecting CXX compiler ABI info - done
micromamba> -- Check for working CXX compiler: /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/g++ - skipped
micromamba> -- Detecting CXX compile features
micromamba> -- Detecting CXX compile features - done
micromamba> -- Building libmamba v1.5.8
micromamba> -- libmamba binary version: v2.0.0
micromamba> -- Found Python3: /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python3.13 (found version "3.13.8") found components: Interpreter
micromamba> -- Performing Test CMAKE_HAVE_LIBC_PTHREAD
micromamba> -- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
micromamba> -- Found Threads: TRUE
micromamba> -- Found nlohmann_json: /nix/store/0cvzm03flrngrv5lf8isy9zzr3wx0awh-nlohmann_json-3.12.0/share/cmake/nlohmann_json/nlohmann_jsonConfig.cmake (found version "3.12.0")
micromamba> -- Adding shared libmamba target
micromamba> -- Setting LTO for target libmamba::libmamba
micromamba>    -> Dynamically linking against libmamba (shared) dependencies
micromamba> -- Found CURL: /nix/store/8np9zvwqmwsnbkbrwm8x7jq4ygdkjz5g-curl-8.16.0/lib/libcurl.so (found version "8.16.0")
micromamba> -- Found LibArchive: /nix/store/nmp4851gz4791xw2rdc85sz8ja5af8yi-libarchive-3.8.1-lib/lib/libarchive.so (found version "3.8.1")
micromamba> -- Found BZip2: /nix/store/gpwlv1hsykscxws6h8r2cv17lkchpmwq-bzip2-1.0.8/lib/libbz2.so (found version "1.0.8")
micromamba> -- Looking for BZ2_bzCompressInit
micromamba> -- Looking for BZ2_bzCompressInit - found
micromamba> -- Found OpenSSL: /nix/store/llswcygvgv9x2sa3z6j7i0g5iqqmn5gn-openssl-3.6.0/lib/libcrypto.so (found version "3.6.0")
micromamba> -- Setting LTO for target micromamba::micromamba
micromamba> -- Micromamba linkage: DYNAMIC
micromamba> -- Configuring done (3.7s)
micromamba> -- Generating done (0.0s)
micromamba> CMake Warning:
micromamba>   Manually-specified variables were not used by the project:
micromamba>
micromamba>     BUILD_TESTING
micromamba>     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
micromamba>     CMAKE_POLICY_DEFAULT_CMP0025
micromamba>
micromamba>
micromamba> -- Build files have been written to: /build/source/build
micromamba> cmake: enabled parallel building
micromamba> cmake: enabled parallel installing
micromamba> Running phase: buildPhase
micromamba> build flags: -j8 SHELL=/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/bash
micromamba> [  2%] Generating shell_scripts/_mamba_activate.bat.cpp
micromamba> [  2%] Generating shell_scripts/micromamba.sh.cpp
micromamba> [  2%] Generating shell_scripts/activate.bat.cpp
micromamba> [  3%] Generating shell_scripts/Mamba.psm1.cpp
micromamba> [  4%] Generating shell_scripts/mamba.xsh.cpp
micromamba> [  5%] Generating shell_scripts/mamba.fish.cpp
micromamba> [  5%] Generating shell_scripts/mamba_completion.posix.cpp
micromamba> [  6%] Generating shell_scripts/compile_pyc.py.cpp
micromamba> [  6%] Generating shell_scripts/mamba_hook.bat.cpp
micromamba> [  7%] Generating shell_scripts/mamba_hook.ps1.cpp
micromamba> [  8%] Generating shell_scripts/micromamba.bat.cpp
micromamba> [  9%] Generating shell_scripts/micromamba.csh.cpp
micromamba> [ 11%] Building CXX object libmamba/CMakeFiles/libmamba.dir/src/version.cpp.o
micromamba> [ 11%] Building CXX object libmamba/CMakeFiles/libmamba.dir/src/util/string.cpp.o
micromamba> [ 12%] Building CXX object libmamba/CMakeFiles/libmamba.dir/src/util/url_manip.cpp.o
micromamba> [ 13%] Building CXX object libmamba/CMakeFiles/libmamba.dir/src/util/url.cpp.o
micromamba> [ 13%] Building CXX object libmamba/CMakeFiles/libmamba.dir/src/solv-cpp/queue.cpp.o
micromamba> [ 14%] Building CXX object libmamba/CMakeFiles/libmamba.dir/src/solv-cpp/repo.cpp.o
micromamba> [ 15%] Building CXX object libmamba/CMakeFiles/libmamba.dir/src/solv-cpp/pool.cpp.o
micromamba> [ 16%] Building CXX object libmamba/CMakeFiles/libmamba.dir/src/util/path_manip.cpp.o
micromamba> [ 17%] Building CXX object libmamba/CMakeFiles/libmamba.dir/src/solv-cpp/solvable.cpp.o
micromamba> /build/source/libmamba/src/solv-cpp/pool.cpp:89:14: warning: 'bool mamba::solv::{anonymous}::is_reldep(Id)' defined but not used [-Wunused-function]
micromamba>    89 |         auto is_reldep(::Id id) -> bool
micromamba> [ 18%] Building CXX object libmamba/CMakeFiles/libmamba.dir/src/solv-cpp/solver.cpp.o
micromamba> [ 19%] Building CXX object libmamba/CMakeFiles/libmamba.dir/src/solv-cpp/transaction.cpp.o
micromamba> /build/source/libmamba/src/solv-cpp/solvable.cpp:477:14: warning: 'void mamba::solv::{anonymous}::solvable_set_bool(Solvable*, Id, bool)' defined but not used [-Wunused-function]
micromamba>   477 |         void solvable_set_bool(::Solvable* s, ::Id key, bool val)
micromamba> [ 19%] Building CXX object libmamba/CMakeFiles/libmamba.dir/src/core/curl.cpp.o
micromamba> [ 20%] Building CXX object libmamba/CMakeFiles/libmamba.dir/src/core/compression.cpp.o
micromamba> [ 21%] Building CXX object libmamba/CMakeFiles/libmamba.dir/src/specs/archive.cpp.o
micromamba> [ 22%] Building CXX object libmamba/CMakeFiles/libmamba.dir/src/specs/platform.cpp.o
micromamba> [ 23%] Building CXX object libmamba/CMakeFiles/libmamba.dir/src/specs/version.cpp.o
micromamba> [ 23%] Building CXX object libmamba/CMakeFiles/libmamba.dir/src/specs/version_spec.cpp.o
micromamba> [ 24%] Building CXX object libmamba/CMakeFiles/libmamba.dir/src/specs/repo_data.cpp.o
micromamba> [ 25%] Building CXX object libmamba/CMakeFiles/libmamba.dir/src/core/singletons.cpp.o
micromamba> /build/source/libmamba/src/core/curl.cpp: In member function 'const std::pair<std::basic_string_view<char>, mamba::CurlLogLevel> mamba::CURLHandle::get_ssl_backend_info()':
micromamba> /build/source/libmamba/src/core/curl.cpp:286:39: warning: 'CURLSSLBACKEND_SECURETRANSPORT' is deprecated: since 8.15.0.  [-Wdeprecated-declarations]
micromamba> In file included from /build/source/libmamba/src/core/curl.hpp:18,
micromamba>                  from /build/source/libmamba/src/core/curl.cpp:15:
micromamba> /nix/store/b65dj8iryqd1bss2qlg5ipxqndngcl9n-curl-8.16.0-dev/include/curl/curl.h:161:3: note: declared here
micromamba>   161 |   CURLSSLBACKEND_SECURETRANSPORT        CURL_DEPRECATED(8.15.0, "") = 9,
micromamba>       |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
micromamba> In file included from /nix/store/nr3dh0ss4xgqb4nzmfjk2zf3pjl3gcl9-fmt-11.2.0-dev/include/fmt/format.h:41,
micromamba>                  from /build/source/libmamba/include/mamba/specs/version.hpp:15,
micromamba>                  from /build/source/libmamba/src/specs/version.cpp:15:
micromamba> /nix/store/nr3dh0ss4xgqb4nzmfjk2zf3pjl3gcl9-fmt-11.2.0-dev/include/fmt/base.h: In instantiation of 'static void fmt::v11::detail::value<Context>::format_custom(void*, fmt::v11::parse_context<typename Context::char_type>&, Context&) [with T = mamba::specs::VersionPartAtom; Formatter = fmt::v11::formatter<mamba::specs::VersionPartAtom>; Context = fmt::v11::context; typename Context::char_type = char]':
micromamba> /nix/store/nr3dh0ss4xgqb4nzmfjk2zf3pjl3gcl9-fmt-11.2.0-dev/include/fmt/base.h:2255:19:   required from 'constexpr fmt::v11::detail::value<Context>::value(T&, fmt::v11::detail::custom_tag) [with T = const mamba::specs::VersionPartAtom; typename std::enable_if<has_formatter<T, typename Context::char_type>(), int>::type <anonymous> = 0; Context = fmt::v11::context]'
micromamba>  2255 |     custom.format = format_custom<value_type, formatter<value_type, char_type>>;
micromamba>       |     ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
micromamba> /nix/store/nr3dh0ss4xgqb4nzmfjk2zf3pjl3gcl9-fmt-11.2.0-dev/include/fmt/base.h:2235:65:   required from 'fmt::v11::detail::value<Context>::value(T&) [with T = const mamba::specs::VersionPartAtom; typename std::enable_if<(std::integral_constant<bool, (((((((std::is_class<T>::value || std::is_enum<T>::value) || std::is_union<T>::value) || std::is_array<T>::value) && (! fmt::v11::detail::has_to_string_view<T, void>::value)) && (! fmt::v11::detail::is_named_arg<T>::value)) && (! fmt::v11::detail::use_format_as<T>::value)) && (! fmt::v11::detail::use_format_as_member<typename std::remove_const<T>::type, std::integral_constant<bool, true> >::value))>::value || (!1)), int>::type <anonymous> = 0; Context = fmt::v11::context]'
micromamba>  2235 |   FMT_CONSTEXPR20 FMT_INLINE value(T& x) : value(x, custom_tag()) {}
micromamba>       |                                                                 ^
micromamba> /nix/store/nr3dh0ss4xgqb4nzmfjk2zf3pjl3gcl9-fmt-11.2.0-dev/include/fmt/format.h:4201:17:   required from 'std::string fmt::v11::format(format_string<T ...>, T&& ...) [with T = {const mamba::specs::VersionPartAtom&}; std::string = std::__cxx11::basic_string<char>; format_string<T ...> = fstring<const mamba::specs::VersionPartAtom&>]'
micromamba>  4201 |   return vformat(fmt.str, vargs<T...>{{args...}});
micromamba>       |          ~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
micromamba> /build/source/libmamba/src/specs/version.cpp:93:27:   required from here
micromamba>    93 |         return fmt::format("{}", *this);
micromamba>       |                ~~~~~~~~~~~^~~~~~~~~~~~~
micromamba> /nix/store/nr3dh0ss4xgqb4nzmfjk2zf3pjl3gcl9-fmt-11.2.0-dev/include/fmt/base.h:2275:29: error: passing 'const fmt::v11::formatter<mamba::specs::VersionPartAtom>' as 'this' argument discards qualifiers [-fpermissive]
micromamba>  2275 |     ctx.advance_to(cf.format(*static_cast<qualified_type*>(arg), ctx));
micromamba>       |                    ~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
micromamba> /build/source/libmamba/include/mamba/specs/version.hpp:171:10: note:   in call to 'auto fmt::v11::formatter<mamba::specs::VersionPartAtom>::format(mamba::specs::VersionPartAtom, FormatContext&) [with FormatContext = fmt::v11::context]'
micromamba>   171 |     auto format(const ::mamba::specs::VersionPartAtom atom, FormatContext& ctx)
micromamba>       |          ^~~~~~
micromamba> /nix/store/nr3dh0ss4xgqb4nzmfjk2zf3pjl3gcl9-fmt-11.2.0-dev/include/fmt/base.h: In instantiation of 'static void fmt::v11::detail::value<Context>::format_custom(void*, fmt::v11::parse_context<typename Context::char_type>&, Context&) [with T = mamba::specs::Version; Formatter = fmt::v11::formatter<mamba::specs::Version>; Context = fmt::v11::context; typename Context::char_type = char]':
micromamba> /nix/store/nr3dh0ss4xgqb4nzmfjk2zf3pjl3gcl9-fmt-11.2.0-dev/include/fmt/base.h:2255:19:   required from 'constexpr fmt::v11::detail::value<Context>::value(T&, fmt::v11::detail::custom_tag) [with T = const mamba::specs::Version; typename std::enable_if<has_formatter<T, typename Context::char_type>(), int>::type <anonymous> = 0; Context = fmt::v11::context]'
micromamba>  2255 |     custom.format = format_custom<value_type, formatter<value_type, char_type>>;
micromamba>       |     ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
micromamba> /nix/store/nr3dh0ss4xgqb4nzmfjk2zf3pjl3gcl9-fmt-11.2.0-dev/include/fmt/base.h:2235:65:   required from 'fmt::v11::detail::value<Context>::value(T&) [with T = const mamba::specs::Version; typename std::enable_if<(std::integral_constant<bool, (((((((std::is_class<T>::value || std::is_enum<T>::value) || std::is_union<T>::value) || std::is_array<T>::value) && (! fmt::v11::detail::has_to_string_view<T, void>::value)) && (! fmt::v11::detail::is_named_arg<T>::value)) && (! fmt::v11::detail::use_format_as<T>::value)) && (! fmt::v11::detail::use_format_as_member<typename std::remove_const<T>::type, std::integral_constant<bool, true> >::value))>::value || (!1)), int>::type <anonymous> = 0; Context = fmt::v11::context]'
micromamba>  2235 |   FMT_CONSTEXPR20 FMT_INLINE value(T& x) : value(x, custom_tag()) {}
micromamba>       |                                                                 ^
micromamba> /nix/store/nr3dh0ss4xgqb4nzmfjk2zf3pjl3gcl9-fmt-11.2.0-dev/include/fmt/format.h:4201:17:   required from 'std::string fmt::v11::format(format_string<T ...>, T&& ...) [with T = {const mamba::specs::Version&}; std::string = std::__cxx11::basic_string<char>; format_string<T ...> = fstring<const mamba::specs::Version&>]'
micromamba>  4201 |   return vformat(fmt.str, vargs<T...>{{args...}});
micromamba>       |          ~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
micromamba> /build/source/libmamba/src/specs/version.cpp:207:27:   required from here
micromamba>   207 |         return fmt::format("{}", *this);
micromamba>       |                ~~~~~~~~~~~^~~~~~~~~~~~~
micromamba> /nix/store/nr3dh0ss4xgqb4nzmfjk2zf3pjl3gcl9-fmt-11.2.0-dev/include/fmt/base.h:2275:29: error: passing 'const fmt::v11::formatter<mamba::specs::Version>' as 'this' argument discards qualifiers [-fpermissive]
micromamba>  2275 |     ctx.advance_to(cf.format(*static_cast<qualified_type*>(arg), ctx));
micromamba>       |                    ~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
micromamba> /build/source/libmamba/include/mamba/specs/version.hpp:191:10: note:   in call to 'auto fmt::v11::formatter<mamba::specs::Version>::format(mamba::specs::Version, FormatContext&) [with FormatContext = fmt::v11::context]'
micromamba>   191 |     auto format(const ::mamba::specs::Version v, FormatContext& ctx)
micromamba>       |          ^~~~~~
micromamba> make[2]: *** [libmamba/CMakeFiles/libmamba.dir/build.make:337: libmamba/CMakeFiles/libmamba.dir/src/specs/version.cpp.o] Error 1
micromamba> make[2]: *** Waiting for unfinished jobs....
micromamba> In file included from /nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/bits/stl_function.h:60,
micromamba>                  from /nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/functional:49,
micromamba>                  from /build/source/libmamba/src/core/curl.cpp:7:
micromamba> In function 'std::_Require<std::__not_<std::__is_tuple_like<_Tp> >, std::is_move_constructible<_Tp>, std::is_micromamba>     inlined from 'std::__enable_if_t<((bool)std::__is_swappable<_Tp>::value)> std::swap(_Tp (&)[_Nm], _Tp (&)[_Nm]) [with _Tp = char; long unsigned int _Nm = 256]' at /nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/micromamba>     inlined from 'mamba::CURLHandle::CURLHandle(mamba::CURLHandle&&)' at /build/source/libmamba/src/core/curlmicromamba> /nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/bits/move.h:234:11: warning: '((__vector(16) char*)((char*)this + 8))[1]' is used uninitialized [-Wuninitialized]
micromamba>   234 |       _Tp __tmp = _GLIBCXX_MOVE(__a);
micromamba>       |           ^~~~~
micromamba> /nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/bits/move.h:234:11: warning: '((__vector(16) char*)((char*)this + 8))[2]' is used uninitialized [-Wuninitialized]
micromamba> /nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/bits/move.h:234:11: warning: '((__vector(16) char*)((char*)this + 8))[3]' is used uninitialized [-Wuninitialized]
micromamba> /nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/bits/move.h:234:11: warning: '((__vector(16) char*)((char*)this + 8))[4]' is used uninitialized [-Wuninitialized]
micromamba> /nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/bits/move.h:234:11: warning: '((__vector(16) char*)((char*)this + 8))[5]' is used uninitialized [-Wuninitialized]
micromamba> /nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/bits/move.h:234:11: warning: '((__vector(16) char*)((char*)this + 8))[6]' is used uninitialized [-Wuninitialized]
micromamba> /nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/bits/move.h:234:11: warning: '((__vector(16) char*)((char*)this + 8))[7]' is used uninitialized [-Wuninitialized]
micromamba> /nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/bits/move.h:234:11: warning: '((__vector(16) char*)((char*)this + 8))[8]' is used uninitialized [-Wuninitialized]
micromamba> /nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/bits/move.h:234:11: warning: '((__vector(16) char*)((char*)this + 8))[9]' is used uninitialized [-Wuninitialized]
micromamba> /nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/bits/move.h:234:11: warning: '((__vector(16) char*)((char*)this + 8))[10]' is used uninitialized [-Wuninitialized]
micromamba> /nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/bits/move.h:234:11: warning: '((__vector(16) char*)((char*)this + 8))[11]' is used uninitialized [-Wuninitialized]
micromamba> /nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/bits/move.h:234:11: warning: '((__vmicromamba> /nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/bits/move.h:234:11: warning: '((__vmicromamba> /nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/bits/move.h:234:11: warning: '((__vmicromamba> /nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/bits/move.h:234:11: warning: '((__vector(16) char*)((char*)this + 8))[15]' is used uninitialized [-Wuninitialized]
micromamba> /nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/bits/move.h:234:11: warning: '((__vector(16) char*)((char*)this + 8))[16]' is used uninitialized [-Wuninitialized]
micromamba> In function 'std::_Require<std::__not_<std::__is_tuple_like<_Tp> >, std::is_move_constructible<_Tp>, std::is_move_assignable<_Tp> > std::swap(_Tp&, _Tp&) [with _Tp = CURLcode]',
micromamba>     inlined from 'mamba::CURLHandle::CURLHandle(mamba::CURLHandle&&)' at /build/source/libmamba/src/core/curl.cpp:255:18:
micromamba> /nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/bits/move.h:234:11: warning: '((type*)this)[2]' is used uninitialized [-Wuninitialized]
micromamba>   234 |       _Tp __tmp = _GLIBCXX_MOVE(__a);
micromamba>       |           ^~~~~
micromamba> make[1]: *** [CMakeFiles/Makefile2:129: libmamba/CMakeFiles/libmamba.dir/all] Error 2
micromamba> make: *** [Makefile:136: all] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.55, NixOS, 25.11 (Xantusia), 25.11.20251025.6a08e6b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source`

### Notify maintainers

@mausch
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456288
