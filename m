From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] python3Packages.peewee: 3.18.2 -> 3.18.3
Date: Sat, 13 Dec 2025 16:07:52 +0000
Message-ID: <468519.r3574451200@nixpkgs.nixlore.dev>
In-Reply-To: <468519@nixpkgs.nixlore.dev>
References: <468519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468519#pullrequestreview-3574451200
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Security change only, everything builds.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 468519`
Commit: `f57f58cbda843f5d0d034fe0d7ea72e0e8a76782`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- matrix-commander
- matrix-commander.dist
- pantalaimon
- pantalaimon-headless
- pantalaimon-headless.dist
- pantalaimon.dist

  :white_check_mark: 196 packages built:

- activitywatch
- aw-notify
- aw-notify.dist
- aw-qt
- aw-qt.dist
- aw-watcher-afk
- aw-watcher-afk.dist
- aw-watcher-window
- aw-watcher-window.dist
- cgt-calc
- cgt-calc.dist
- cozy
- etesync-dav
- etesync-dav.dist
- fava-investor (python313Packages.fava-investor)
- fava-investor.dist (python313Packages.fava-investor.dist)
- frigate
- gwe
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- mlflow-server
- mlflow-server.dist
- open-webui
- open-webui.dist
- pentestgpt
- pentestgpt.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- python312Packages.aw-client
- python312Packages.aw-client.dist
- python312Packages.aw-core
- python312Packages.aw-core.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.etesync
- python312Packages.etesync.dist
- python312Packages.fava-investor
- python312Packages.fava-investor.dist
- python312Packages.flask-admin
- python312Packages.flask-admin.dist
- python312Packages.flask-security
- python312Packages.flask-security.dist
- python312Packages.flask-session2
- python312Packages.flask-session2.dist
- python312Packages.langchain
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-classic
- python312Packages.langchain-classic.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-deepseek
- python312Packages.langchain-deepseek.dist
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-xai
- python312Packages.langchain-xai.dist
- python312Packages.langchain.dist
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint-mongodb
- python312Packages.langgraph-checkpoint-mongodb.dist
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph-cli
- python312Packages.langgraph-cli.dist
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist
- python312Packages.langgraph-runtime-inmem
- python312Packages.langgraph-runtime-inmem.dist
- python312Packages.langgraph-store-mongodb
- python312Packages.langgraph-store-mongodb.dist
- python312Packages.langgraph.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.peewee
- python312Packages.peewee-migrate
- python312Packages.peewee-migrate.dist
- python312Packages.peewee.dist
- python312Packages.pgvector
- python312Packages.pgvector.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.semgrep
- python312Packages.semgrep.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist
- python312Packages.troi
- python312Packages.troi.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.whispers
- python312Packages.whispers.dist
- python312Packages.wtf-peewee
- python312Packages.wtf-peewee.dist
- python312Packages.yfinance
- python312Packages.yfinance.dist
- python313Packages.aw-client
- python313Packages.aw-client.dist
- python313Packages.aw-core
- python313Packages.aw-core.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.etesync
- python313Packages.etesync.dist
- python313Packages.flask-admin
- python313Packages.flask-admin.dist
- python313Packages.flask-security
- python313Packages.flask-security.dist
- python313Packages.flask-session2
- python313Packages.flask-session2.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-classic
- python313Packages.langchain-classic.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.langgraph.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.peewee
- python313Packages.peewee-migrate
- python313Packages.peewee-migrate.dist
- python313Packages.peewee.dist
- python313Packages.pgvector
- python313Packages.pgvector.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- semgrep (python313Packages.semgrep)
- semgrep.dist (python313Packages.semgrep.dist)
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.troi
- python313Packages.troi.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- whispers (python313Packages.whispers)
- whispers.dist (python313Packages.whispers.dist)
- python313Packages.wtf-peewee
- python313Packages.wtf-peewee.dist
- python313Packages.yfinance
- python313Packages.yfinance.dist
- route-detect
- route-detect.dist
- smbcrawler
- smbcrawler.dist
- sqlite-web
- sqlite-web.dist
- swaggerhole
- swaggerhole.dist
- vorta
- vorta.dist

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
