From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asphalt: init at 2.0.2
Date: Thu, 24 Sep 2026 11:03:47 +0000
Message-ID: <506404.c5812840475@nixpkgs.nixlore.dev>
In-Reply-To: <506404@nixpkgs.nixlore.dev>
References: <506404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506404#issuecomment-5812840475
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are failing


```


---- brace_glob_sync_does_not_wipe_lockfile stdout ----

thread 'brace_glob_sync_does_not_wipe_lockfile' (8576) panicked at /rustc/48a229ceaefd4985c50990b14116b6d856af0985/library/core/src/ops/function.rs:250:5:
Unexpected failure.
code=101
stderr=``````
[WARN  fontdb] Fallback to loading from known font dir paths.
[WARN  rustls_platform_verifier::verification::others] Error loading CA root certificate: failed to read PEM from file: No such file or directory (os error 2) at \'/no-cert-file.crt\'

thread \'main\' (8597) panicked at /build/asphalt-2.0.2-vendor/source-registry-0/reqwest-0.13.3/src/async_impl/client.rs:2478:38:
Client::new(): reqwest::Error { kind: Builder, source: General(\"No CA certificates were loaded from the system\") }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
```
command=`cd "/build/.tmpZxoOgQ" && ASPHALT_API_KEY="test" ASPHALT_TEST="true" "/build/source/target/x86_64-unknown-linux-gnu/release/asphalt" "sync"`
code=101
stdout=""
stderr=```
[WARN  fontdb] Fallback to loading from known font dir paths.
[WARN  rustls_platform_verifier::verification::others] Error loading CA root certificate: failed to read PEM from file: No such file or directory (os error 2) at \'/no-cert-file.crt\'

thread \'main\' (8597) panicked at /build/asphalt-2.0.2-vendor/source-registry-0/reqwest-0.13.3/src/async_impl/client.rs:2478:38:
Client::new(): reqwest::Error { kind: Builder, source: General(\"No CA certificates were loaded from the system\") }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

```
