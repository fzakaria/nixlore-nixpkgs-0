From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.19.5
Date: Fri, 14 Nov 2025 08:35:23 +0000
Message-ID: <460095.c3531590814@nixpkgs.nixlore.dev>
In-Reply-To: <460095@nixpkgs.nixlore.dev>
References: <460095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460095#issuecomment-3531590814
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 460095`
Commit: `526be8653119bd83ba8805e3d20daa58fe7d91a8`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- postgresql14Packages.pg_search
- postgresql15Packages.pg_search
- postgresql16Packages.pg_search
- postgresqlPackages.pg_search (postgresql17Packages.pg_search)

  :white_check_mark: 1 package built:

- cargo-pgrx_0_15_0

---

Error logs: `x86_64-linux`

postgresql14Packages.pg_search
<pre>  process didn&#x27;t exit successfully: `/build/source/target/release/build/lindera-ko-dic-a433f0895d438c8d/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-changed=Cargo.toml
  cargo::rustc-env=LINDERA_WORKDIR=/build/source/target/release/build/lindera-ko-dic-27f74fab73e46370/out

  --- stderr
  Error: &quot;Failed to download a valid file from all sources&quot;
error: failed to run custom build command for `lindera-cc-cedict v0.43.3`
note: To improve backtraces for build dependencies, set the CARGO_PROFILE_RELEASE_BUILD_OVERRIDE_DEBUG=true environment variable to enable debug information generation.

Caused by:
  process didn&#x27;t exit successfully: `/build/source/target/release/build/lindera-cc-cedict-c6449cdf3fda4250/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-changed=Cargo.toml
  cargo::rustc-env=LINDERA_WORKDIR=/build/source/target/release/build/lindera-cc-cedict-b3b312df7541dd5d/out

  --- stderr
  Error: &quot;Failed to download a valid file from all sources&quot;</pre>

postgresql15Packages.pg_search
<pre>  process didn&#x27;t exit successfully: `/build/source/target/release/build/lindera-cc-cedict-c6449cdf3fda4250/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-changed=Cargo.toml
  cargo::rustc-env=LINDERA_WORKDIR=/build/source/target/release/build/lindera-cc-cedict-b3b312df7541dd5d/out

  --- stderr
  Error: &quot;Failed to download a valid file from all sources&quot;
error: failed to run custom build command for `lindera-ipadic v0.43.3`
note: To improve backtraces for build dependencies, set the CARGO_PROFILE_RELEASE_BUILD_OVERRIDE_DEBUG=true environment variable to enable debug information generation.

Caused by:
  process didn&#x27;t exit successfully: `/build/source/target/release/build/lindera-ipadic-b9430b10f5e2943b/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-changed=Cargo.toml
  cargo::rustc-env=LINDERA_WORKDIR=/build/source/target/release/build/lindera-ipadic-98189e87963964aa/out

  --- stderr
  Error: &quot;Failed to download a valid file from all sources&quot;</pre>

postgresql16Packages.pg_search
<pre>  process didn&#x27;t exit successfully: `/build/source/target/release/build/lindera-ko-dic-a433f0895d438c8d/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-changed=Cargo.toml
  cargo::rustc-env=LINDERA_WORKDIR=/build/source/target/release/build/lindera-ko-dic-27f74fab73e46370/out

  --- stderr
  Error: &quot;Failed to download a valid file from all sources&quot;
error: failed to run custom build command for `lindera-ipadic v0.43.3`
note: To improve backtraces for build dependencies, set the CARGO_PROFILE_RELEASE_BUILD_OVERRIDE_DEBUG=true environment variable to enable debug information generation.

Caused by:
  process didn&#x27;t exit successfully: `/build/source/target/release/build/lindera-ipadic-b9430b10f5e2943b/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-changed=Cargo.toml
  cargo::rustc-env=LINDERA_WORKDIR=/build/source/target/release/build/lindera-ipadic-98189e87963964aa/out

  --- stderr
  Error: &quot;Failed to download a valid file from all sources&quot;</pre>
