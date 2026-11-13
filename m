From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgdog: fix build
Date: Fri, 13 Nov 2026 17:16:56 +0000
Message-ID: <587719.c6859904155@nixpkgs.nixlore.dev>
In-Reply-To: <587719@nixpkgs.nixlore.dev>
References: <587719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587719#issuecomment-6859904155
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587719`
Commit: `37aa34ed21bea9848a4e8c6295fb69f738a76d1c`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- pgdog

---

pgdog
<pre>          &gt;&gt;&gt; referenced by pgdog.2d135f56976f2035-cgu.0
          &gt;&gt;&gt;               /build/source/target/x86_64-unknown-linux-gnu/release/deps/pgdog-7d4e959a134d295c.pgdog.2d135f56976f2035-cgu.0.rcgu.o:(&lt;alloc::raw_vec::RawVecInner&gt;::finish_grow)
          &gt;&gt;&gt; referenced by pgdog.2d135f56976f2035-cgu.0
          &gt;&gt;&gt;               /build/source/target/x86_64-unknown-linux-gnu/release/deps/pgdog-7d4e959a134d295c.pgdog.2d135f56976f2035-cgu.0.rcgu.o:(&lt;alloc::raw_vec::RawVecInner&gt;::finish_grow)
          &gt;&gt;&gt; referenced 35 more times
          mold: error: undefined symbol: mallctl
          &gt;&gt;&gt; referenced by pgdog.2d135f56976f2035-cgu.0
          &gt;&gt;&gt;               /build/source/target/x86_64-unknown-linux-gnu/release/deps/pgdog-7d4e959a134d295c.pgdog.2d135f56976f2035-cgu.0.rcgu.o:(pgdog::main)
          mold: error: undefined symbol: sdallocx
          &gt;&gt;&gt; referenced by pgdog.2d135f56976f2035-cgu.0
          &gt;&gt;&gt;               /build/source/target/x86_64-unknown-linux-gnu/release/deps/pgdog-7d4e959a134d295c.pgdog.2d135f56976f2035-cgu.0.rcgu.o:(&lt;pgdog_config::replication::ReplicaLag&gt;::deserialize_optional::&lt;toml_edit::de::value::ValueDeserializer&gt;)
          &gt;&gt;&gt; referenced by pgdog.2d135f56976f2035-cgu.0
          &gt;&gt;&gt;               /build/source/target/x86_64-unknown-linux-gnu/release/deps/pgdog-7d4e959a134d295c.pgdog.2d135f56976f2035-cgu.0.rcgu.o:(&lt;pgdog_config::replication::ReplicaLag&gt;::deserialize_optional::&lt;toml_edit::de::value::ValueDeserializer&gt;)
          &gt;&gt;&gt; referenced by pgdog.2d135f56976f2035-cgu.0
          &gt;&gt;&gt;               /build/source/target/x86_64-unknown-linux-gnu/release/deps/pgdog-7d4e959a134d295c.pgdog.2d135f56976f2035-cgu.0.rcgu.o:(&lt;pgdog_config::replication::ReplicaLag&gt;::deserialize_optional::&lt;toml_edit::de::value::ValueDeserializer&gt;)
          &gt;&gt;&gt; referenced 32712 more times
          collect2: error: ld returned 1 exit status

error: could not compile `pgdog` (bin &quot;pgdog&quot;) due to 1 previous error</pre>
