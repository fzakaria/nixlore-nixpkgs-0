From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: 0.4.26 -> 0.4.28
Date: Mon, 03 Nov 2025 15:30:21 +0000
Message-ID: <448537.c3481130609@nixpkgs.nixlore.dev>
In-Reply-To: <448537@nixpkgs.nixlore.dev>
References: <448537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448537#issuecomment-3481130609
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448537`
Commit: [`8ebf4cab8e0192a3590d17821201b447add8b54c`](https://github.com/NixOS/nixpkgs/commit/8ebf4cab8e0192a3590d17821201b447add8b54c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8ebf4cab8e0192a3590d17821201b447add8b54c..pull/448537/head))
Merge: [`b9dc60b029bb2a9fedd330588328c9cdf4753c17`](https://github.com/NixOS/nixpkgs/commit/b9dc60b029bb2a9fedd330588328c9cdf4753c17)

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/19039662127

---
### `x86_64-linux`

  :x: 1 package failed to build:

- openrct2

---

Error logs: `x86_64-linux`

openrct2
<pre>      |                                                                        ^
[  1%] Building CXX object CMakeFiles/libopenrct2.dir/src/openrct2/Date.cpp.o
In file included from /nix/store/0cvzm03flrngrv5lf8isy9zzr3wx0awh-nlohmann_json-3.12.0/include/nlohmann/adl_serializer.hpp:15:
/nix/store/0cvzm03flrngrv5lf8isy9zzr3wx0awh-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/to_json.hpp: In function &#x27;void nlohmann::json_abi_v3_12_0::detail::to_json(BasicJsonType&amp;, const std::filesystem::__cxx11::path&amp;)&#x27;:
/nix/store/0cvzm03flrngrv5lf8isy9zzr3wx0awh-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/to_json.hpp:447:16: error: &#x27;u8string&#x27; in namespace &#x27;std&#x27; does not name a type
  447 |     const std::u8string s = p.u8string();
      |                ^~~~~~~~
/nix/store/0cvzm03flrngrv5lf8isy9zzr3wx0awh-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/to_json.hpp:26:1: note: &#x27;std::u8string&#x27; is defined in header &#x27;&lt;string&gt;&#x27;; this is probably fixable by adding &#x27;#include &lt;string&gt;&#x27;
   25 | #include &lt;nlohmann/detail/iterators/iteration_proxy.hpp&gt;
  +++ |+#include &lt;string&gt;
   26 | #include &lt;nlohmann/detail/meta/cpp_future.hpp&gt;
/nix/store/0cvzm03flrngrv5lf8isy9zzr3wx0awh-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/to_json.hpp:448:21: error: &#x27;s&#x27; was not declared in this scope
  448 |     j = std::string(s.begin(), s.end());
      |                     ^
[  1%] Building CXX object CMakeFiles/libopenrct2.dir/src/openrct2/Diagnostic.cpp.o
[  1%] Building CXX object CMakeFiles/libopenrct2.dir/src/openrct2/Editor.cpp.o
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
In file included from /nix/store/gmj9hhw0g4yhxjj79yhmhy0n7117fw67-nlohmann_json-3.12.0/include/nlohmann/adl_serializer.hpp:15:
/nix/store/gmj9hhw0g4yhxjj79yhmhy0n7117fw67-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/to_json.hpp: In function &#x27;void nlohmann::json_abi_v3_12_0::detail::to_json(BasicJsonType&amp;, const std::filesystem::__cxx11::path&amp;)&#x27;:
/nix/store/gmj9hhw0g4yhxjj79yhmhy0n7117fw67-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/to_json.hpp:447:16: error: &#x27;u8string&#x27; in namespace &#x27;std&#x27; does not name a type
  447 |     const std::u8string s = p.u8string();
      |                ^~~~~~~~
/nix/store/gmj9hhw0g4yhxjj79yhmhy0n7117fw67-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/to_json.hpp:26:1: note: &#x27;std::u8string&#x27; is defined in header &#x27;&lt;string&gt;&#x27;; this is probably fixable by adding &#x27;#include &lt;string&gt;&#x27;
   25 | #include &lt;nlohmann/detail/iterators/iteration_proxy.hpp&gt;
  +++ |+#include &lt;string&gt;
   26 | #include &lt;nlohmann/detail/meta/cpp_future.hpp&gt;
/nix/store/gmj9hhw0g4yhxjj79yhmhy0n7117fw67-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/to_json.hpp:448:21: error: &#x27;s&#x27; was not declared in this scope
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
