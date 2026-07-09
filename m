From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.{plperl,plpython3,plr}.withPackages: fix
Date: Thu, 09 Jul 2026 22:40:37 +0000
Message-ID: <539717.c4930196531@nixpkgs.nixlore.dev>
In-Reply-To: <539717@nixpkgs.nixlore.dev>
References: <539717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539717#issuecomment-4930196531
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539717 --additional-package postgresql_14.passthru.tests --additional-package postgresqlPackages.plperl.tests --additional-package postgresql_15.passthru.tests --additional-package postgresql_18.passthru.tests --additional-package postgresqlPackages.plr.tests --additional-package postgresqlPackages.plpython3.tests --additional-package postgresql_17.passthru.tests --additional-package postgresql_16.passthru.tests --additional-package postgresql_19.passthru.tests`
Commit: `7d99c6e693fc87d816d4cedcee820e9d5d4c3a8a`

---
### `x86_64-linux`

  :x: 19 packages failed to build:

- discourse
- discourseAllPlugins
- froide
- mlflow-server
- open-webui
- postgresql19Packages.omnigres
- python313Packages.daft
- python313Packages.mlflow
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.sagemaker-mlflow
- python313Packages.txtai
- python314Packages.daft
- python314Packages.mlflow
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.sagemaker-mlflow
- python314Packages.txtai
- umap

  :white_check_mark: 108 packages built:

- haskellPackages.haskell-pgmq
- langgraph-cli (python314Packages.langgraph-cli)
- orioledb
- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresql16Packages.omnigres
- postgresql17Packages.omnigres
- postgresqlPackages.omnigres (postgresql18Packages.omnigres)
- postgresqlPackages.plperl.tests.extension
- postgresqlPackages.plpython3.tests.extension
- postgresqlPackages.plr.tests.extension
- postgresql_14.passthru.tests.pkg-config
- postgresql_14.passthru.tests.postgresql-jit
- postgresql_14.passthru.tests.postgresql-replication
- postgresql_14.passthru.tests.postgresql-tls-client-cert
- postgresql_14.passthru.tests.postgresql-wal-receiver
- postgresql_14.passthru.tests.postgresql.postgresql
- postgresql_14.passthru.tests.postgresql.postgresql-backup-all
- postgresql_14.passthru.tests.postgresql.postgresql-clauses
- postgresql_14_jit
- postgresql_15.passthru.tests.pkg-config
- postgresql_15.passthru.tests.postgresql-jit
- postgresql_15.passthru.tests.postgresql-replication
- postgresql_15.passthru.tests.postgresql-tls-client-cert
- postgresql_15.passthru.tests.postgresql-wal-receiver
- postgresql_15.passthru.tests.postgresql.postgresql
- postgresql_15.passthru.tests.postgresql.postgresql-backup-all
- postgresql_15.passthru.tests.postgresql.postgresql-clauses
- postgresql_15_jit
- postgresql_16.passthru.tests.pkg-config
- postgresql_16.passthru.tests.postgresql-jit
- postgresql_16.passthru.tests.postgresql-replication
- postgresql_16.passthru.tests.postgresql-tls-client-cert
- postgresql_16.passthru.tests.postgresql-wal-receiver
- postgresql_16.passthru.tests.postgresql.postgresql
- postgresql_16.passthru.tests.postgresql.postgresql-backup-all
- postgresql_16.passthru.tests.postgresql.postgresql-clauses
- postgresql_16_jit
- postgresql_17.passthru.tests.pkg-config
- postgresql_17.passthru.tests.postgresql-jit
- postgresql_17.passthru.tests.postgresql-replication
- postgresql_17.passthru.tests.postgresql-tls-client-cert
- postgresql_17.passthru.tests.postgresql-wal-receiver
- postgresql_17.passthru.tests.postgresql.postgresql
- postgresql_17.passthru.tests.postgresql.postgresql-backup-all
- postgresql_17.passthru.tests.postgresql.postgresql-clauses
- postgresql_17_jit
- postgresql_18.passthru.tests.pkg-config
- postgresql_18.passthru.tests.postgresql-jit
- postgresql_18.passthru.tests.postgresql-replication
- postgresql_18.passthru.tests.postgresql-tls-client-cert
- postgresql_18.passthru.tests.postgresql-wal-receiver
- postgresql_18.passthru.tests.postgresql.postgresql
- postgresql_18.passthru.tests.postgresql.postgresql-backup-all
- postgresql_18.passthru.tests.postgresql.postgresql-clauses
- postgresql_jit (postgresql_18_jit)
- postgresql_19.passthru.tests.pkg-config
- postgresql_19.passthru.tests.postgresql-jit
- postgresql_19.passthru.tests.postgresql-replication
- postgresql_19.passthru.tests.postgresql-tls-client-cert
- postgresql_19.passthru.tests.postgresql-wal-receiver
- postgresql_19.passthru.tests.postgresql.postgresql
- postgresql_19.passthru.tests.postgresql.postgresql-backup-all
- postgresql_19.passthru.tests.postgresql.postgresql-clauses
- postgresql_19_jit
- python313Packages.databricks-sdk
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-deepseek
- python313Packages.langchain-mongodb
- python313Packages.langchain-openai
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-cli
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-store-mongodb
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.pgvector
- python314Packages.databricks-sdk
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-store-mongodb
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.pgvector

---
### `aarch64-linux`

  :x: 19 packages failed to build:

- discourse
- discourseAllPlugins
- froide
- mlflow-server
- open-webui
- postgresql19Packages.omnigres
- python313Packages.daft
- python313Packages.mlflow
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.sagemaker-mlflow
- python313Packages.txtai
- python314Packages.daft
- python314Packages.mlflow
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.sagemaker-mlflow
- python314Packages.txtai
- umap

  :white_check_mark: 108 packages built:

- haskellPackages.haskell-pgmq
- langgraph-cli (python314Packages.langgraph-cli)
- orioledb
- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresql16Packages.omnigres
- postgresql17Packages.omnigres
- postgresqlPackages.omnigres (postgresql18Packages.omnigres)
- postgresqlPackages.plperl.tests.extension
- postgresqlPackages.plpython3.tests.extension
- postgresqlPackages.plr.tests.extension
- postgresql_14.passthru.tests.pkg-config
- postgresql_14.passthru.tests.postgresql-jit
- postgresql_14.passthru.tests.postgresql-replication
- postgresql_14.passthru.tests.postgresql-tls-client-cert
- postgresql_14.passthru.tests.postgresql-wal-receiver
- postgresql_14.passthru.tests.postgresql.postgresql
- postgresql_14.passthru.tests.postgresql.postgresql-backup-all
- postgresql_14.passthru.tests.postgresql.postgresql-clauses
- postgresql_14_jit
- postgresql_15.passthru.tests.pkg-config
- postgresql_15.passthru.tests.postgresql-jit
- postgresql_15.passthru.tests.postgresql-replication
- postgresql_15.passthru.tests.postgresql-tls-client-cert
- postgresql_15.passthru.tests.postgresql-wal-receiver
- postgresql_15.passthru.tests.postgresql.postgresql
- postgresql_15.passthru.tests.postgresql.postgresql-backup-all
- postgresql_15.passthru.tests.postgresql.postgresql-clauses
- postgresql_15_jit
- postgresql_16.passthru.tests.pkg-config
- postgresql_16.passthru.tests.postgresql-jit
- postgresql_16.passthru.tests.postgresql-replication
- postgresql_16.passthru.tests.postgresql-tls-client-cert
- postgresql_16.passthru.tests.postgresql-wal-receiver
- postgresql_16.passthru.tests.postgresql.postgresql
- postgresql_16.passthru.tests.postgresql.postgresql-backup-all
- postgresql_16.passthru.tests.postgresql.postgresql-clauses
- postgresql_16_jit
- postgresql_17.passthru.tests.pkg-config
- postgresql_17.passthru.tests.postgresql-jit
- postgresql_17.passthru.tests.postgresql-replication
- postgresql_17.passthru.tests.postgresql-tls-client-cert
- postgresql_17.passthru.tests.postgresql-wal-receiver
- postgresql_17.passthru.tests.postgresql.postgresql
- postgresql_17.passthru.tests.postgresql.postgresql-backup-all
- postgresql_17.passthru.tests.postgresql.postgresql-clauses
- postgresql_17_jit
- postgresql_18.passthru.tests.pkg-config
- postgresql_18.passthru.tests.postgresql-jit
- postgresql_18.passthru.tests.postgresql-replication
- postgresql_18.passthru.tests.postgresql-tls-client-cert
- postgresql_18.passthru.tests.postgresql-wal-receiver
- postgresql_18.passthru.tests.postgresql.postgresql
- postgresql_18.passthru.tests.postgresql.postgresql-backup-all
- postgresql_18.passthru.tests.postgresql.postgresql-clauses
- postgresql_jit (postgresql_18_jit)
- postgresql_19.passthru.tests.pkg-config
- postgresql_19.passthru.tests.postgresql-jit
- postgresql_19.passthru.tests.postgresql-replication
- postgresql_19.passthru.tests.postgresql-tls-client-cert
- postgresql_19.passthru.tests.postgresql-wal-receiver
- postgresql_19.passthru.tests.postgresql.postgresql
- postgresql_19.passthru.tests.postgresql.postgresql-backup-all
- postgresql_19.passthru.tests.postgresql.postgresql-clauses
- postgresql_19_jit
- python313Packages.databricks-sdk
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-deepseek
- python313Packages.langchain-mongodb
- python313Packages.langchain-openai
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-cli
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-store-mongodb
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.pgvector
- python314Packages.databricks-sdk
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-store-mongodb
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.pgvector

---

postgresql19Packages.omnigres
<pre>/build/source/deps/libfyaml/src/lib/fy-parse.c:3170:30: warning: variable &#x27;trailing_ws&#x27; set but not used [-Wunused-but-set-variable]
 3170 |         size_t length, line_length, trailing_ws, trailing_breaks_length;
      |                                     ^
/build/source/deps/libfyaml/src/lib/fy-parse.c:3171:9: warning: variable &#x27;leading_ws&#x27; set but not used [-Wunused-but-set-variable]
 3171 |         size_t leading_ws;
      |                ^
[  6%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-token.c.o
[  6%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-types.c.o
[  6%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-utf8.c.o
[  6%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-utils.c.o
[  8%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-walk.c.o
[  8%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/xxhash/xxhash.c.o
2 warnings generated.
[  8%] Linking C static library libfyaml.a
[  8%] Built target fyaml
[  8%] Linking CXX static library libpugixml.a
[  8%] Built target pugixml-static
[  8%] Linking CXX executable inja
[  8%] Built target inja
make: *** [Makefile:146: all] Error 2</pre>

---

postgresql19Packages.omnigres
<pre> 2210 |             DH_free(dh);
      |             ^
/nix/store/mq04iffrpsgnhhl1bqmzax1nl605jszm-openssl-3.6.3-dev/include/openssl/dh.h:211:1: note: &#x27;DH_free&#x27; has been explicitly marked deprecated here
  211 | OSSL_DEPRECATEDIN_3_0 void DH_free(DH *dh);
      | ^
/nix/store/mq04iffrpsgnhhl1bqmzax1nl605jszm-openssl-3.6.3-dev/include/openssl/macros.h:229:31: note: expanded from macro &#x27;OSSL_DEPRECATEDIN_3_0&#x27;
  229 | #define OSSL_DEPRECATEDIN_3_0 OSSL_DEPRECATED(3.0)
      |                               ^
/nix/store/mq04iffrpsgnhhl1bqmzax1nl605jszm-openssl-3.6.3-dev/include/openssl/macros.h:61:47: note: expanded from macro &#x27;OSSL_DEPRECATED&#x27;
   61 | #define OSSL_DEPRECATED(since) __attribute__((deprecated))
      |                                               ^
2 warnings generated.
2 warnings generated.
[ 53%] Linking C executable h2o
[ 53%] Built target h2o
[ 53%] Linking C static library libpcre2-8.a
[ 53%] Built target pcre2-8-static
[ 53%] Linking CXX executable inja
[ 53%] Built target inja
make: *** [Makefile:146: all] Error 2</pre>
