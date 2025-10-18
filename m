From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsar-engine: init at 0.2.42
Date: Sat, 18 Oct 2025 23:16:15 +0000
Message-ID: <453332.c3419054524@nixpkgs.nixlore.dev>
In-Reply-To: <453332@nixpkgs.nixlore.dev>
References: <453332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453332#issuecomment-3419054524
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 453332`
Commit: `364561eb8c8548c6b3147f86e4711364147f2ab9`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pulsar-engine

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pulsar-engine

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- pulsar-engine

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- pulsar-engine

---

Error logs: `x86_64-linux`

pulsar-engine
<pre>   Compiling icu_properties_data v2.0.1
   Compiling icu_collections v2.0.0
   Compiling icu_provider v2.0.0
   Compiling aligned-vec v0.6.4
   Compiling gpu-alloc v0.6.0
   Compiling rayon v1.11.0
   Compiling async-signal v0.2.13
   Compiling num-derive v0.4.2
   Compiling minimal-lexical v0.2.1
   Compiling tinyvec_macros v0.1.1
   Compiling siphasher v1.0.1
   Compiling built v0.7.7
   Compiling rav1e v0.7.1
   Compiling tinyvec v1.10.0
   Compiling nom v7.1.3
   Compiling v_frame v0.3.9

thread &#x27;main&#x27; panicked at cargo-auditable/src/cargo_auditable.rs:40:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace</pre>

---

Error logs: `aarch64-linux`

pulsar-engine
<pre>   Compiling event-listener-strategy v0.5.4
   Compiling spin v0.9.8
   Compiling adler2 v2.0.1
   Compiling miniz_oxide v0.8.9
   Compiling sha1_smol v1.0.1
   Compiling crc32fast v1.5.0
   Compiling uuid v1.18.1
   Compiling lazy_static v1.5.0
   Compiling tracing-core v0.1.34
   Compiling either v1.15.0
   Compiling async-channel v2.5.0
   Compiling polling v3.11.0
   Compiling aho-corasick v1.1.3
   Compiling regex-syntax v0.8.8
   Compiling stable_deref_trait v1.2.1
   Compiling regex-automata v0.4.13

thread &#x27;main&#x27; panicked at cargo-auditable/src/cargo_auditable.rs:40:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace</pre>
