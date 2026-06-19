From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_*: set strictDeps for withPackages/JIT
Date: Fri, 19 Jun 2026 22:02:13 +0000
Message-ID: <533324.c4754976264@nixpkgs.nixlore.dev>
In-Reply-To: <533324@nixpkgs.nixlore.dev>
References: <533324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533324#issuecomment-4754976264
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533324 --additional-package postgresql_14.passthru.tests --additional-package postgresql_19.passthru.tests --additional-package postgresql_17.passthru.tests --additional-package postgresql_15.passthru.tests --additional-package postgresql_16.passthru.tests --additional-package postgresql_18.passthru.tests`
Commit: `f9fa41bfe9b982a7a0c0a6dfce0022c17070789c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- postgresql19Packages.omnigres

  :white_check_mark: 122 packages built:

- discourse
- discourseAllPlugins
- froide
- haskellPackages.haskell-pgmq
- langgraph-cli (python313Packages.langgraph-cli)
- mlflow-server
- open-webui
- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresql16Packages.omnigres
- postgresqlPackages.omnigres (postgresql17Packages.omnigres)
- postgresql18Packages.omnigres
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
- postgresql_jit (postgresql_17_jit)
- postgresql_18.passthru.tests.pkg-config
- postgresql_18.passthru.tests.postgresql-jit
- postgresql_18.passthru.tests.postgresql-replication
- postgresql_18.passthru.tests.postgresql-tls-client-cert
- postgresql_18.passthru.tests.postgresql-wal-receiver
- postgresql_18.passthru.tests.postgresql.postgresql
- postgresql_18.passthru.tests.postgresql.postgresql-backup-all
- postgresql_18.passthru.tests.postgresql.postgresql-clauses
- postgresql_18_jit
- postgresql_19.passthru.tests.pkg-config
- postgresql_19.passthru.tests.postgresql-jit
- postgresql_19.passthru.tests.postgresql-replication
- postgresql_19.passthru.tests.postgresql-tls-client-cert
- postgresql_19.passthru.tests.postgresql-wal-receiver
- postgresql_19.passthru.tests.postgresql.postgresql
- postgresql_19.passthru.tests.postgresql.postgresql-backup-all
- postgresql_19.passthru.tests.postgresql.postgresql-clauses
- postgresql_19_jit
- python313Packages.daft
- python313Packages.databricks-sdk
- python313Packages.executorch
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
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-store-mongodb
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.pgvector
- python313Packages.sagemaker-mlflow
- python313Packages.torchtune
- python313Packages.txtai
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
- python314Packages.langgraph-cli
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-store-mongodb
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.pgvector
- python314Packages.sagemaker-mlflow
- python314Packages.txtai
- umap

---
### `aarch64-linux`

  :x: 1 package failed to build:

- postgresql19Packages.omnigres

  :white_check_mark: 120 packages built:

- discourse
- discourseAllPlugins
- froide
- haskellPackages.haskell-pgmq
- langgraph-cli (python313Packages.langgraph-cli)
- mlflow-server
- open-webui
- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresql16Packages.omnigres
- postgresqlPackages.omnigres (postgresql17Packages.omnigres)
- postgresql18Packages.omnigres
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
- postgresql_jit (postgresql_17_jit)
- postgresql_18.passthru.tests.pkg-config
- postgresql_18.passthru.tests.postgresql-jit
- postgresql_18.passthru.tests.postgresql-replication
- postgresql_18.passthru.tests.postgresql-tls-client-cert
- postgresql_18.passthru.tests.postgresql-wal-receiver
- postgresql_18.passthru.tests.postgresql.postgresql
- postgresql_18.passthru.tests.postgresql.postgresql-backup-all
- postgresql_18.passthru.tests.postgresql.postgresql-clauses
- postgresql_18_jit
- postgresql_19.passthru.tests.pkg-config
- postgresql_19.passthru.tests.postgresql-jit
- postgresql_19.passthru.tests.postgresql-replication
- postgresql_19.passthru.tests.postgresql-tls-client-cert
- postgresql_19.passthru.tests.postgresql-wal-receiver
- postgresql_19.passthru.tests.postgresql.postgresql
- postgresql_19.passthru.tests.postgresql.postgresql-backup-all
- postgresql_19.passthru.tests.postgresql.postgresql-clauses
- postgresql_19_jit
- python313Packages.daft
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
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-store-mongodb
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.pgvector
- python313Packages.sagemaker-mlflow
- python313Packages.txtai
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
- python314Packages.langgraph-cli
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-store-mongodb
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.pgvector
- python314Packages.sagemaker-mlflow
- python314Packages.txtai
- umap

---

postgresql19Packages.omnigres
<pre>      |                               ^
/nix/store/wxws7pwyzk8mbmjc1rwwwx9v184hh67v-openssl-3.6.2-dev/include/openssl/macros.h:61:47: note: expanded from macro &#x27;OSSL_DEPRECATED&#x27;
   61 | #define OSSL_DEPRECATED(since) __attribute__((deprecated))
      |                                               ^
/build/source/deps/h2o/src/main.c:2210:13: warning: &#x27;DH_free&#x27; is deprecated [-Wdeprecated-declarations]
 2210 |             DH_free(dh);
      |             ^
/nix/store/wxws7pwyzk8mbmjc1rwwwx9v184hh67v-openssl-3.6.2-dev/include/openssl/dh.h:211:1: note: &#x27;DH_free&#x27; has been explicitly marked deprecated here
  211 | OSSL_DEPRECATEDIN_3_0 void DH_free(DH *dh);
      | ^
/nix/store/wxws7pwyzk8mbmjc1rwwwx9v184hh67v-openssl-3.6.2-dev/include/openssl/macros.h:229:31: note: expanded from macro &#x27;OSSL_DEPRECATEDIN_3_0&#x27;
  229 | #define OSSL_DEPRECATEDIN_3_0 OSSL_DEPRECATED(3.0)
      |                               ^
/nix/store/wxws7pwyzk8mbmjc1rwwwx9v184hh67v-openssl-3.6.2-dev/include/openssl/macros.h:61:47: note: expanded from macro &#x27;OSSL_DEPRECATED&#x27;
   61 | #define OSSL_DEPRECATED(since) __attribute__((deprecated))
      |                                               ^
2 warnings generated.
[ 43%] Linking C executable h2o
[ 43%] Built target h2o
make: *** [Makefile:146: all] Error 2</pre>

---

postgresql19Packages.omnigres
<pre> 2210 |             DH_free(dh);
      |             ^
/nix/store/is2mz9ln2mszv2fl59wg5rr7casdqyk5-openssl-3.6.2-dev/include/openssl/dh.h:211:1: note: &#x27;DH_free&#x27; has been explicitly marked deprecated here
  211 | OSSL_DEPRECATEDIN_3_0 void DH_free(DH *dh);
      | ^
/nix/store/is2mz9ln2mszv2fl59wg5rr7casdqyk5-openssl-3.6.2-dev/include/openssl/macros.h:229:31: note: expanded from macro &#x27;OSSL_DEPRECATEDIN_3_0&#x27;
  229 | #define OSSL_DEPRECATEDIN_3_0 OSSL_DEPRECATED(3.0)
      |                               ^
/nix/store/is2mz9ln2mszv2fl59wg5rr7casdqyk5-openssl-3.6.2-dev/include/openssl/macros.h:61:47: note: expanded from macro &#x27;OSSL_DEPRECATED&#x27;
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
