From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: 0.4.26 -> 0.4.28
Date: Fri, 10 Oct 2025 00:05:25 +0000
Message-ID: <448537.c3387828107@nixpkgs.nixlore.dev>
In-Reply-To: <448537@nixpkgs.nixlore.dev>
References: <448537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448537#issuecomment-3387828107
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#448537](https://github.com/NixOS/nixpkgs/pull/448537)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448537`
Commit: [`cfc477a7d8cc237e2fb59240659d8e2cc44e3e84`](https://github.com/NixOS/nixpkgs/commit/cfc477a7d8cc237e2fb59240659d8e2cc44e3e84) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cfc477a7d8cc237e2fb59240659d8e2cc44e3e84..pull/448537/head))
Merge: [`726a594cbc88d3d5734a2b0a836c7fd5e932e9fb`](https://github.com/NixOS/nixpkgs/commit/726a594cbc88d3d5734a2b0a836c7fd5e932e9fb)

Logs: https://github.com/jopejoe1/nixpkgs-review-gha/actions/runs/18392152254

---
### `x86_64-linux`

  :x: 1 package failed to build:

- openrct2

---

Error logs: `x86_64-linux`

openrct2
<pre>  544 |     p = std_fs::path(std::u8string_view(reinterpret_cast&lt;const char8_t*&gt;(s.data()), s.size()));
      |                                                                        ^
In file included from /nix/store/j7nvp5651w4ibr4i2gl4dfx1gmjnvp1x-nlohmann_json-3.12.0/include/nlohmann/adl_serializer.hpp:15:
/nix/store/j7nvp5651w4ibr4i2gl4dfx1gmjnvp1x-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/to_json.hpp: In function &#x27;void nlohmann::json_abi_v3_12_0::detail::to_json(BasicJsonType&amp;, const std::filesystem::__cxx11::path&amp;)&#x27;:
/nix/store/j7nvp5651w4ibr4i2gl4dfx1gmjnvp1x-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/to_json.hpp:447:16: error: &#x27;u8string&#x27; in namespace &#x27;std&#x27; does not name a type
  447 |     const std::u8string s = p.u8string();
      |                ^~~~~~~~
/nix/store/j7nvp5651w4ibr4i2gl4dfx1gmjnvp1x-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/to_json.hpp:26:1: note: &#x27;std::u8string&#x27; is defined in header &#x27;&lt;string&gt;&#x27;; this is probably fixable by adding &#x27;#include &lt;string&gt;&#x27;
   25 | #include &lt;nlohmann/detail/iterators/iteration_proxy.hpp&gt;
  +++ |+#include &lt;string&gt;
   26 | #include &lt;nlohmann/detail/meta/cpp_future.hpp&gt;
/nix/store/j7nvp5651w4ibr4i2gl4dfx1gmjnvp1x-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/to_json.hpp:448:21: error: &#x27;s&#x27; was not declared in this scope
  448 |     j = std::string(s.begin(), s.end());
      |                     ^
[  1%] Building CXX object CMakeFiles/libopenrct2.dir/src/openrct2/Date.cpp.o
[  1%] Building CXX object CMakeFiles/libopenrct2.dir/src/openrct2/Diagnostic.cpp.o
make[2]: *** [CMakeFiles/libopenrct2.dir/build.make:79: CMakeFiles/libopenrct2.dir/src/openrct2/AssetPack.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:95: CMakeFiles/libopenrct2.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- openrct2

---

Error logs: `aarch64-linux`

openrct2
<pre>  544 |     p = std_fs::path(std::u8string_view(reinterpret_cast&lt;const char8_t*&gt;(s.data()), s.size()));
      |                                                                        ^
In file included from /nix/store/46bn0pyxwgds134zq2s4n619k8a2j0ns-nlohmann_json-3.12.0/include/nlohmann/adl_serializer.hpp:15:
/nix/store/46bn0pyxwgds134zq2s4n619k8a2j0ns-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/to_json.hpp: In function &#x27;void nlohmann::json_abi_v3_12_0::detail::to_json(BasicJsonType&amp;, const std::filesystem::__cxx11::path&amp;)&#x27;:
/nix/store/46bn0pyxwgds134zq2s4n619k8a2j0ns-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/to_json.hpp:447:16: error: &#x27;u8string&#x27; in namespace &#x27;std&#x27; does not name a type
  447 |     const std::u8string s = p.u8string();
      |                ^~~~~~~~
/nix/store/46bn0pyxwgds134zq2s4n619k8a2j0ns-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/to_json.hpp:26:1: note: &#x27;std::u8string&#x27; is defined in header &#x27;&lt;string&gt;&#x27;; this is probably fixable by adding &#x27;#include &lt;string&gt;&#x27;
   25 | #include &lt;nlohmann/detail/iterators/iteration_proxy.hpp&gt;
  +++ |+#include &lt;string&gt;
   26 | #include &lt;nlohmann/detail/meta/cpp_future.hpp&gt;
/nix/store/46bn0pyxwgds134zq2s4n619k8a2j0ns-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/to_json.hpp:448:21: error: &#x27;s&#x27; was not declared in this scope
  448 |     j = std::string(s.begin(), s.end());
      |                     ^
[  1%] Building CXX object CMakeFiles/libopenrct2.dir/src/openrct2/Date.cpp.o
[  1%] Building CXX object CMakeFiles/libopenrct2.dir/src/openrct2/Diagnostic.cpp.o
make[2]: *** [CMakeFiles/libopenrct2.dir/build.make:79: CMakeFiles/libopenrct2.dir/src/openrct2/AssetPack.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:95: CMakeFiles/libopenrct2.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
