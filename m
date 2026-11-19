From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ormsgpack: 1.13.0 -> 1.13.1
Date: Thu, 19 Nov 2026 19:49:18 +0000
Message-ID: <590218.c7020395025@nixpkgs.nixlore.dev>
In-Reply-To: <590218@nixpkgs.nixlore.dev>
References: <590218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590218#issuecomment-7020395025
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590218 --checkout commit`
Commit: `52ab5faeb404ed41de2d7ac0648e9884aa1e5a83`

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- python313Packages.django-vcache
- python314Packages.django-vcache

  ✅ 65 packages built:

- python313Packages.daft
- python313Packages.databricks-sdk
- mlflow-server
- langgraph-cli
- python313Packages.fish-audio-sdk
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-deepseek
- python313Packages.langchain-mongodb
- python313Packages.langchain-openai
- python313Packages.langchain-sail
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-cli
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-store-mongodb
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.mmcv
- python313Packages.ormsgpack
- python313Packages.sagemaker-mlflow
- python313Packages.nemo-relay
- python314Packages.databricks-sdk
- python314Packages.fish-audio-sdk
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python313Packages.mmengine
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langchain-sail
- python314Packages.langgraph-cli
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-store-mongodb
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.daft
- python314Packages.nemo-relay
- python314Packages.ormsgpack
- python314Packages.sagemaker-mlflow
- python314Packages.mmengine
- python314Packages.mmcv
- open-webui

---

python313Packages.django-vcache
<pre>   Compiling tokio-rustls v0.26.4
   Compiling redis v1.4.1
   Compiling vcache-core v3.2.0 (/nix/var/nix/builds/nix-66340-4172273690/source/crates/vcache-core)
error[E0599]: no method named `set_user_timeout` found for struct `TcpSettings` in the current scope
  --&gt; crates/vcache-core/src/connection.rs:98:10
   |
95 | /     redis::io::tcp::TcpSettings::default()
96 | |         .set_nodelay(true)
97 | |         .set_keepalive(keepalive)
98 | |         .set_user_timeout(Duration::from_secs(45))
   | |         -^^^^^^^^^^^^^^^^ method not found in `TcpSettings`
   | |_________|
   |

For more information about this error, try `rustc --explain E0599`.
error: could not compile `vcache-core` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO CARGO_ENCODED_RUSTFLAGS=&quot;-Cforce-frame-pointers=yes\u{1f}-C\u{1f}link-arg=-undefined\u{1f}-C\u{1f}link-arg=dynamic_lookup&quot; PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.13-64bit&quot; PYO3_PYTHON=&quot;/nix/store/h6hvazn2xcwak078z715jclval02d3dl-python3-3.13.18/bin/python3.13&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/h6hvazn2xcwak078z715jclval02d3dl-python3-3.13.18/bin/python3.13&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;10&quot; &quot;--profile&quot; &quot;release&quot; &quot;--features&quot; &quot;pyo3/extension-module&quot; &quot;--target&quot; &quot;aarch64-apple-darwin&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/nix/var/nix/builds/nix-66340-4172273690/source/crates/vcache-pyo3/Cargo.toml&quot; &quot;--lib&quot; &quot;--crate-type&quot; &quot;cdylib&quot; &quot;--&quot; &quot;-C&quot; &quot;link-args=-Wl,-install_name,@rpath/django_vcache._driver.cpython-313-darwin.so&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>

python314Packages.django-vcache
<pre>   Compiling tokio-rustls v0.26.4
   Compiling redis v1.4.1
   Compiling vcache-core v3.2.0 (/nix/var/nix/builds/nix-66340-4172273695/source/crates/vcache-core)
error[E0599]: no method named `set_user_timeout` found for struct `TcpSettings` in the current scope
  --&gt; crates/vcache-core/src/connection.rs:98:10
   |
95 | /     redis::io::tcp::TcpSettings::default()
96 | |         .set_nodelay(true)
97 | |         .set_keepalive(keepalive)
98 | |         .set_user_timeout(Duration::from_secs(45))
   | |         -^^^^^^^^^^^^^^^^ method not found in `TcpSettings`
   | |_________|
   |

For more information about this error, try `rustc --explain E0599`.
error: could not compile `vcache-core` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO CARGO_ENCODED_RUSTFLAGS=&quot;-Cforce-frame-pointers=yes\u{1f}-C\u{1f}link-arg=-undefined\u{1f}-C\u{1f}link-arg=dynamic_lookup&quot; PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.14-64bit&quot; PYO3_PYTHON=&quot;/nix/store/3j0hvszcqcb2vwm5dz0xxfb06cx49k86-python3-3.14.10/bin/python3.14&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/3j0hvszcqcb2vwm5dz0xxfb06cx49k86-python3-3.14.10/bin/python3.14&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;10&quot; &quot;--profile&quot; &quot;release&quot; &quot;--features&quot; &quot;pyo3/extension-module&quot; &quot;--target&quot; &quot;aarch64-apple-darwin&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/nix/var/nix/builds/nix-66340-4172273695/source/crates/vcache-pyo3/Cargo.toml&quot; &quot;--lib&quot; &quot;--crate-type&quot; &quot;cdylib&quot; &quot;--&quot; &quot;-C&quot; &quot;link-args=-Wl,-install_name,@rpath/django_vcache._driver.cpython-314-darwin.so&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>
