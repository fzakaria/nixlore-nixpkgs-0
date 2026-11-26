From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-js: 3.21.4 -> 4.0.3
Date: Thu, 26 Nov 2026 19:24:37 +0000
Message-ID: <584956.c7201552721@nixpkgs.nixlore.dev>
In-Reply-To: <584956@nixpkgs.nixlore.dev>
References: <584956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584956#issuecomment-7201552721
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584956`
Commit: `750324b541b97fca0f66f3294591c9e853b109a1`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- anytype
- anytype-heart

  :white_check_mark: 1 package built:

- protoc-gen-js

---

Error logs: `x86_64-linux`

anytype-heart
<pre>go: downloading github.com/dunglas/httpsfv v1.1.1
go: downloading github.com/holiman/uint256 v1.2.4
go: downloading lukechampine.com/blake3 v1.4.1
go: downloading github.com/go-playground/universal-translator v0.18.1
go: downloading github.com/leodido/go-urn v1.4.0
go: downloading github.com/polydawn/refmt v0.90.0
go: downloading github.com/go-playground/locales v0.14.1
go: downloading github.com/go-logr/logr v1.4.4
go: downloading go.opentelemetry.io/otel/metric v1.46.0
go: downloading github.com/go-logr/stdr v1.2.2
go: downloading go.opentelemetry.io/auto/sdk v1.2.1
go: downloading modernc.org/memory v1.12.1
go: downloading modernc.org/mathutil v1.7.1
go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
github.com/anyproto/anytype-heart/pkg/lib/localstore/ftsearch: disallowed LTO section &quot;.llvmbc&quot; in #cgo LDFLAGS: /build/source/deps/libs/linux-amd64-musl/libtantivy_go.a
# github.com/mattn/go-sqlite3
sqlite3-binding.c: In function &#x27;sqlite3ShadowTableName&#x27;:
sqlite3-binding.c:123133:9: warning: assignment discards &#x27;const&#x27; qualifier from pointer target type [-Wdiscarded-qualifiers]
123133 |   zTail = strrchr(zName, &#x27;_&#x27;);
       |         ^</pre>
