From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.55.0 -> 0.56.0
Date: Wed, 03 Jun 2026 21:35:35 +0000
Message-ID: <527736.c4616918203@nixpkgs.nixlore.dev>
In-Reply-To: <527736@nixpkgs.nixlore.dev>
References: <527736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527736#issuecomment-4616918203
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527736 --additional-package vector.tests`
Commit: `ac82bb52d2de24b81920f79e9ae8e904f867fc37`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- vector
- vector.tests.api
- vector.tests.caddy-clickhouse
- vector.tests.dnstap
- vector.tests.file-sink
- vector.tests.journald-clickhouse
- vector.tests.nginx-clickhouse

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- vector
- vector.tests.api
- vector.tests.caddy-clickhouse
- vector.tests.dnstap
- vector.tests.file-sink
- vector.tests.journald-clickhouse
- vector.tests.nginx-clickhouse

---

vector
<pre>   Compiling hickory-resolver v0.26.0
   Compiling tungstenite v0.20.1
   Compiling heim-net v0.1.0-rc.1 (https://github.com/vectordotdev/heim.git?branch=update-deps#b62e0420)
   Compiling hostname v0.3.1
   Compiling inotify v0.11.0
   Compiling kube-core v3.0.1
   Compiling typed-builder v0.22.0
   Compiling nkeys v0.4.5
   Compiling sqlx-macros v0.8.6
   Compiling bson v2.15.0
error: failed to run custom build command for `databricks-zerobus-ingest-sdk v2.0.1`

Caused by:
  process didn&#x27;t exit successfully: `/build/source/target/release/build/databricks-zerobus-ingest-sdk-ae66cdb71add4770/build-script-build` (exit status: 101)
  --- stderr

  thread &#x27;main&#x27; (18274) panicked at /build/vector-0.56.0-vendor/source-registry-0/databricks-zerobus-ingest-sdk-2.0.1/build.rs:4:29:
  Failed to compile protos Custom { kind: Other, error: &quot;protoc failed: zerobus_service.proto: File does not reside within any path specified using --proto_path (or -I).  You must specify a --proto_path which encompasses this file.  Note that the proto_path must be an exact prefix of the .proto file names -- protoc is too dumb to figure out when two paths (e.g. absolute and relative) are equivalent (it&#x27;s harder than you think).\n&quot; }
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

---

vector
<pre>   Compiling greptime-proto v0.1.0
   Compiling hostname v0.3.1
   Compiling inotify v0.11.0
   Compiling arrow v58.1.0
   Compiling nkeys v0.4.5
   Compiling aws-smithy-checksums v0.64.6
   Compiling aws-smithy-cbor v0.61.4
   Compiling mongodb-internal-macros v3.7.0
   Compiling arr_macro_impl v0.2.1
   Compiling bson v2.15.0
error: failed to run custom build command for `databricks-zerobus-ingest-sdk v2.0.1`

Caused by:
  process didn&#x27;t exit successfully: `/build/source/target/release/build/databricks-zerobus-ingest-sdk-a80bdc4f1de131f8/build-script-build` (exit status: 101)
  --- stderr

  thread &#x27;main&#x27; (24532) panicked at /build/vector-0.56.0-vendor/source-registry-0/databricks-zerobus-ingest-sdk-2.0.1/build.rs:4:29:
  Failed to compile protos Custom { kind: Other, error: &quot;protoc failed: zerobus_service.proto: File does not reside within any path specified using --proto_path (or -I).  You must specify a --proto_path which encompasses this file.  Note that the proto_path must be an exact prefix of the .proto file names -- protoc is too dumb to figure out when two paths (e.g. absolute and relative) are equivalent (it&#x27;s harder than you think).\n&quot; }
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
