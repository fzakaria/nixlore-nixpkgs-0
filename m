From: "tarantoj" <tarantoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bigquery-emulator: use pname and version instead of name
Date: Thu, 22 Jan 2026 00:38:35 +0000
Message-ID: <482450.c3781879868@nixpkgs.nixlore.dev>
In-Reply-To: <482450@nixpkgs.nixlore.dev>
References: <482450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482450#issuecomment-3781879868
X-GitHub-Login: tarantoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482450`
Commit: `525cf221bbbd04fa86d945283b59409f52dc01fd`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- bigquery-emulator

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bigquery-emulator

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- bigquery-emulator

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- bigquery-emulator

---

Error logs: `x86_64-linux`

bigquery-emulator
<pre>In file included from vendor/github.com/goccy/go-zetasql/internal/ccall/absl/status/statusor.h:47:
In file included from vendor/github.com/goccy/go-zetasql/internal/ccall/absl/base/call_once.h:34:
In file included from vendor/github.com/goccy/go-zetasql/internal/ccall/absl/base/internal/invoke.h:42:
vendor/github.com/goccy/go-zetasql/internal/ccall/absl/meta/type_traits.h:494:17: warning: builtin __has_trivial_assign is deprecated; use __is_trivially_assignable instead [-Wdeprecated-builtins]
vendor/github.com/goccy/go-zetasql/internal/ccall/absl/meta/type_traits.h:234:24: note: in instantiation of template class &#x27;zetasql_parser_parser_absl::is_trivially_copy_assignable&lt;unsigned char&gt;&#x27; requested here
vendor/github.com/goccy/go-zetasql/internal/ccall/absl/meta/type_traits.h:234:7: note: in instantiation of template class &#x27;zetasql_parser_parser_absl::conjunction&lt;zetasql_parser_parser_absl::is_trivially_copy_assignable&lt;unsigned char&gt;, zetasql_parser_parser_absl::is_trivially_destructible&lt;unsigned char&gt;&gt;&#x27; requested here
vendor/github.com/goccy/go-zetasql/internal/ccall/absl/meta/type_traits.h:234:7: note: in instantiation of template class &#x27;zetasql_parser_parser_absl::conjunction&lt;zetasql_parser_parser_absl::is_trivially_copy_constructible&lt;unsigned char&gt;, zetasql_parser_parser_absl::is_trivially_copy_assignable&lt;unsigned char&gt;, zetasql_parser_parser_absl::is_trivially_destructible&lt;unsigned char&gt;&gt;&#x27; requested here
vendor/github.com/goccy/go-zetasql/internal/ccall/absl/container/internal/inlined_vector.h:322:16: note: in instantiation of template class &#x27;zetasql_parser_parser_absl::conjunction&lt;std::is_same&lt;std::allocator&lt;unsigned char&gt;, std::allocator&lt;unsigned char&gt;&gt;, zetasql_parser_parser_absl::is_trivially_copy_constructible&lt;unsigned char&gt;, zetasql_parser_parser_absl::is_trivially_copy_assignable&lt;unsigned char&gt;, zetasql_parser_parser_absl::is_trivially_destructible&lt;unsigned char&gt;&gt;&#x27; requested here
vendor/github.com/goccy/go-zetasql/internal/ccall/absl/container/inlined_vector.h:117:3: note: in instantiation of member function &#x27;zetasql_parser_parser_absl::inlined_vector_internal::Storage&lt;unsigned char, 2048, std::allocator&lt;unsigned char&gt;&gt;::~Storage&#x27; requested here
vendor/github.com/goccy/go-zetasql/internal/ccall/re2/re2/onepass.cc:414:38: note: in instantiation of member function &#x27;zetasql_parser_parser_absl::InlinedVector&lt;unsigned char, 2048&gt;::InlinedVector&#x27; requested here
In file included from bind.cc:97:
In file included from vendor/github.com/goccy/go-zetasql/internal/ccall/zetasql/parser/ast_node.h:25:
In file included from vendor/github.com/goccy/go-zetasql/internal/ccall/zetasql/public/parse_location.h:28:
In file included from vendor/github.com/goccy/go-zetasql/internal/ccall/absl/status/statusor.h:47:
In file included from vendor/github.com/goccy/go-zetasql/internal/ccall/absl/base/call_once.h:34:
In file included from vendor/github.com/goccy/go-zetasql/internal/ccall/absl/base/internal/invoke.h:42:
vendor/github.com/goccy/go-zetasql/internal/ccall/absl/meta/type_traits.h:350:36: warning: builtin __has_trivial_constructor is deprecated; use __is_trivially_constructible instead [-Wdeprecated-builtins]
vendor/github.com/goccy/go-zetasql/internal/ccall/absl/container/fixed_array.h:100:19: note: in instantiation of template class &#x27;zetasql_parser_parser_absl::is_trivially_default_constructible&lt;std::basic_string_view&lt;char&gt;&gt;&#x27; requested here
vendor/github.com/goccy/go-zetasql/internal/ccall/absl/container/fixed_array.h:136:9: note: in instantiation of member function &#x27;zetasql_parser_parser_absl::FixedArray&lt;std::basic_string_view&lt;char&gt;, 17&gt;::DefaultConstructorIsNonTrivial&#x27; requested here
vendor/github.com/goccy/go-zetasql/internal/ccall/re2/re2/re2.cc:902:49: note: in instantiation of member function &#x27;zetasql_parser_parser_absl::FixedArray&lt;std::basic_string_view&lt;char&gt;, 17&gt;::FixedArray&#x27; requested here</pre>
