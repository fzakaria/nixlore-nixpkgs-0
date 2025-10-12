From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [testing] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Sun, 12 Oct 2025 07:01:35 +0000
Message-ID: <445695.c3394001719@nixpkgs.nixlore.dev>
In-Reply-To: <445695@nixpkgs.nixlore.dev>
References: <445695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445695#issuecomment-3394001719
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445695`
Commit: [`3bc38a34ea485ef07e3ebbe1b13e08a9d885918d`](https://github.com/NixOS/nixpkgs/commit/3bc38a34ea485ef07e3ebbe1b13e08a9d885918d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3bc38a34ea485ef07e3ebbe1b13e08a9d885918d..pull/445695/head))
Merge: [`95ec679b464ae677aaf270d4b420477ed79db27d`](https://github.com/NixOS/nixpkgs/commit/95ec679b464ae677aaf270d4b420477ed79db27d)

Logs: https://github.com/cameronraysmith/nixpkgs-review-gha/actions/runs/18438770301

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-445695-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/jykpn2lwj1svmr9b4w5mbngmwb2rm7x1-python3.13-acquire-3.20.1 \
  /nix/store/841gzp78dml5fns5whzfjsf7f4dz9vbb-python3.13-acquire-3.20.1-dist \
  /nix/store/p5p66ablssxzggca0f8kggclbkr9k3y9-duckdb-1.4.1 \
  /nix/store/wnrwrzzdgg0sw3q77afgsam8m0bxxj4c-duckdb-1.4.1-dev \
  /nix/store/iyc050wwsfiq4br7a9fy874lshnhs66r-duckdb-1.4.1-lib \
  /nix/store/ssn1igi3c0wzx9hg1y2hksm1akkm21i2-harlequin-2.1.2 \
  /nix/store/6pb74abf2blryd481h5wd1mig2xr1kih-harlequin-2.1.2-dist \
  /nix/store/y3yg4f77m8yzq5rd90dchdbk0zvlqzw5-open-webui-0.6.33 \
  /nix/store/qz015wsri7568bp7a59mcza7gapcls08-open-webui-0.6.33-dist \
  /nix/store/bh4a8hn411zyyjd1923w6qgi9vk8g2yi-python3.13-wacz-0.5.0 \
  /nix/store/hjkhfd7pcfr86sglq5qpy3ifiwh6jhjk-python3.13-wacz-0.5.0-dist \
  /nix/store/w4nbm3bs801k4hkjafb2kyd4x7wqkmd4-python3.12-dissect-cobaltstrike-1.2.1 \
  /nix/store/ijjrnkyfqkggz2m1pbvvv3mw1ynrx35g-python3.12-dissect-cobaltstrike-1.2.1-dist \
  /nix/store/x4s8v9q7ilaqlbiy6lfi8jnayhbx2w6s-python3.12-duckdb-engine-0.17.0 \
  /nix/store/gjbnjwq4k4bdm9s0kqbyyhj07yw3i5wc-python3.12-duckdb-engine-0.17.0-dist \
  /nix/store/2i48wsyklbq9g3fdva1rwyink1vwv57s-python3.12-duckdb-1.4.1 \
  /nix/store/1ikqnz66jrbck7v9xvjhjqdna34m2nlw-python3.12-duckdb-1.4.1-dist \
  /nix/store/f35hm2l0fg6z5b85b3il1m4ay7iszsl0-python3.12-flow-record-3.20 \
  /nix/store/s1dynk58rlxxcg6i6pndbq7j8rlp6s63-python3.12-flow-record-3.20-dist \
  /nix/store/q1wmajp0bddk1mzqkzfsa1n238pif444-python3.12-frictionless-5.18.1 \
  /nix/store/70p720bbiqm88ykwq0axsivhb88c3l4s-python3.12-frictionless-5.18.1-dist \
  /nix/store/hkdnwcp5cran9krjd3faf7sj1hgynb7i-python3.12-lancedb-0.21.2 \
  /nix/store/33g09i37gfzi8icc0q8hr1jcps2jijwf-python3.12-lancedb-0.21.2-dist \
  /nix/store/nr244hf16wmjqqqld0q5ikgns1y4i61y-python3.12-langchain-community-0.3.27 \
  /nix/store/gwmq2lmnx9fc9bcgsbqllrnk8iq1isfz-python3.12-langchain-community-0.3.27-dist \
  /nix/store/8644pdrvm7mvbg9azqisjrcarkh0h8fb-python3.12-langchain-experimental-0.3.4 \
  /nix/store/cgrp5ks4qirz2mn72yjj1q8il60c7fyx-python3.12-langchain-experimental-0.3.4-dist \
  /nix/store/4d3598yi7bzvmwhr2csxc6iz1b2yqxzg-python3.12-pylance-0.38.2 \
  /nix/store/nl6xy6ik4kyqv33rgs36dbyczxjr2gx5-python3.12-pylance-0.38.2-dist \
  /nix/store/6rbzjv3xfz0ql2bipywx0s32ib6slgxh-python3.12-svgdigitizer-0.13.0 \
  /nix/store/ydswhnxwvijwcb5n4iibxf7kk48pmnsd-python3.12-svgdigitizer-0.13.0-dist \
  /nix/store/c3a12fqsbliky759gcjjy068h4gfaqm5-python3.12-wacz-0.5.0 \
  /nix/store/67xxk96j77lkjqyjhxljddwivg1n76yp-python3.12-wacz-0.5.0-dist \
  /nix/store/7irk113i3mgffjivgy4p2v0xcs03rim9-python3.13-dissect-cobaltstrike-1.2.1 \
  /nix/store/dhgxs5id8fd5s3s9i2g6w425c8cvdiwb-python3.13-dissect-cobaltstrike-1.2.1-dist \
  /nix/store/w8w1kpddqrzg41ajiqffw6q8rd6an2q0-python3.13-dissect-target-3.23.1 \
  /nix/store/b8c2gijkqawv5qp0q1p07rcinj2kdllz-python3.13-dissect-target-3.23.1-dist \
  /nix/store/vy3azd3cxr0gja28xg1s21m6ya0djgkg-python3.13-dissect-3.20.1 \
  /nix/store/i04dqanxdkidfi7bfdbir5fkwmidd4d3-python3.13-dissect-3.20.1-dist \
  /nix/store/v343dg92fzv2qhprb73wwcg8w8052y84-python3.13-duckdb-engine-0.17.0 \
  /nix/store/rbx6k4gfnl4vm1d5zsc5awmfzbn2dy3m-python3.13-duckdb-engine-0.17.0-dist \
  /nix/store/al6x0h0k41vz0rizb9mb200vpfc5x4q0-python3.13-duckdb-1.4.1 \
  /nix/store/1sb9hb7l7gvpmnshssa7lb4k155ndzxf-python3.13-duckdb-1.4.1-dist \
  /nix/store/ms3iv56528ks87ky4pvyv4q6kanyz651-python3.13-flow-record-3.20 \
  /nix/store/qgrars1lfr673g553zcwjfnrfn0x26yr-python3.13-flow-record-3.20-dist \
  /nix/store/59wfgaw79n559mvnhl6qa2b5j2kq4flr-python3.13-frictionless-5.18.1 \
  /nix/store/38qj1pisnsn15vwdnvl6n3yr7zm6mrjn-python3.13-frictionless-5.18.1-dist \
  /nix/store/89s1p99fni89fz4xs6jsvh1aylqr1an8-python3.13-lancedb-0.21.2 \
  /nix/store/q04sj51q950w258ghikwjz2wqyw7q3i0-python3.13-lancedb-0.21.2-dist \
  /nix/store/7c7nxrkkf5dm43l3bjmqcrcs47q3yv65-python3.13-langchain-community-0.3.27 \
  /nix/store/2x1fskb7gxnrhgai74pp1jl1dwr5agnn-python3.13-langchain-community-0.3.27-dist \
  /nix/store/ghjakc27lsm14pwqy8w1b6rhziaij42i-python3.13-langchain-experimental-0.3.4 \
  /nix/store/wvnsn199l8dqa90l4cdwi6y4i7zapgrr-python3.13-langchain-experimental-0.3.4-dist \
  /nix/store/4rzr0m80apd4w2clmw8irdzq9x82wzvg-python3.13-pylance-0.38.2 \
  /nix/store/rl3166pl8i409lndvm2i4g0zydy7j90a-python3.13-pylance-0.38.2-dist \
  /nix/store/46fv8kxkncll21w1x4k5vn1ysfmrmdvn-python3.13-svgdigitizer-0.13.0 \
  /nix/store/9k9iy0gviicdmwmy2v2wp6j30k8aqkgl-python3.13-svgdigitizer-0.13.0-dist \
  /nix/store/b1zpvyfqsva99w78hn2lpwa7zvh2l5hk-vimplugin-nvim-dbee-0.1.9
```
---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- picosnitch
- picosnitch.dist
- skytemple
- skytemple.dist

  :x: 613 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alpaca
- apkleaks
- apkleaks.dist
- azure-cli-extensions.rdbms-connect
- azure-cli-extensions.rdbms-connect.dist
- beets (beetsPackages.beets, beetsPackages.beets-stable, python313Packages.beets)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist, python313Packages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc, python313Packages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man, python313Packages.beets.man)
- calibre
- checkov
- checkov.dist
- contact
- contact.dist
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- cve-bin-tool
- cve-bin-tool.dist
- das
- das.dist
- deeptools
- deeptools.dist
- exo
- exo.dist
- flattenReferencesGraph
- flattenReferencesGraph.dist
- hp2p
- jadx
- marimo (python313Packages.marimo)
- marimo.dist (python313Packages.marimo.dist)
- multiqc
- multiqc.dist
- mycli
- mycli.dist
- newelle
- pianotrans
- pianotrans.dist
- piper-tts
- piper-tts.dist
- pitivi
- prowler
- prowler.dist
- python312Packages.altair
- python312Packages.altair.dist
- python312Packages.ax-platform
- python312Packages.ax-platform.dist
- python312Packages.backtesting
- python312Packages.backtesting.dist
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python312Packages.bokeh
- python312Packages.bokeh.dist
- python312Packages.bumps
- python312Packages.bumps.dist
- python312Packages.chart-studio
- python312Packages.chart-studio.dist
- python312Packages.coiled
- python312Packages.coiled.dist
- python312Packages.compressai
- python312Packages.compressai.dist
- python312Packages.crewai
- python312Packages.crewai.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.dash
- python312Packages.dash-bootstrap-components
- python312Packages.dash-bootstrap-components.dist
- python312Packages.dash-bootstrap-templates
- python312Packages.dash-bootstrap-templates.dist
- python312Packages.dash.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.energyflow
- python312Packages.energyflow.dist
- python312Packages.experiment-utilities
- python312Packages.experiment-utilities.dist
- python312Packages.explorerscript
- python312Packages.explorerscript.dist
- python312Packages.fastai
- python312Packages.fastai.dist
- python312Packages.fmpy
- python312Packages.fmpy.dist
- python312Packages.formulaic
- python312Packages.formulaic.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.holistic-trace-analysis
- python312Packages.holistic-trace-analysis.dist
- python312Packages.holoviews
- python312Packages.holoviews.dist
- python312Packages.hvplot
- python312Packages.hvplot.dist
- python312Packages.ibis-framework
- python312Packages.ibis-framework.dist
- python312Packages.igraph
- python312Packages.igraph.dist
- python312Packages.intake
- python312Packages.intake.dist
- python312Packages.iplotx
- python312Packages.iplotx.dist
- python312Packages.itables
- python312Packages.itables.dist
- python312Packages.jupysql
- python312Packages.jupysql.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.kmapper
- python312Packages.kmapper.dist
- python312Packages.kokoro
- python312Packages.kokoro.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.leidenalg
- python312Packages.leidenalg.dist
- python312Packages.lerobot
- python312Packages.lerobot.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.lifelines
- python312Packages.lifelines.dist
- python312Packages.linearmodels
- python312Packages.linearmodels.dist
- python312Packages.livelossplot
- python312Packages.livelossplot.dist
- python312Packages.llama-cloud-services
- python312Packages.llama-cloud-services.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-core
- python312Packages.llama-index-core.dist
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-gemini.dist
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-embeddings-google.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llama-index-embeddings-ollama
- python312Packages.llama-index-embeddings-ollama.dist
- python312Packages.llama-index-embeddings-openai
- python312Packages.llama-index-embeddings-openai.dist
- python312Packages.llama-index-graph-stores-nebula
- python312Packages.llama-index-graph-stores-nebula.dist
- python312Packages.llama-index-graph-stores-neo4j
- python312Packages.llama-index-graph-stores-neo4j.dist
- python312Packages.llama-index-graph-stores-neptune
- python312Packages.llama-index-graph-stores-neptune.dist
- python312Packages.llama-index-indices-managed-llama-cloud
- python312Packages.llama-index-indices-managed-llama-cloud.dist
- python312Packages.llama-index-legacy
- python312Packages.llama-index-legacy.dist
- python312Packages.llama-index-llms-ollama
- python312Packages.llama-index-llms-ollama.dist
- python312Packages.llama-index-llms-openai
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-llms-openai-like.dist
- python312Packages.llama-index-llms-openai.dist
- python312Packages.llama-index-multi-modal-llms-openai
- python312Packages.llama-index-multi-modal-llms-openai.dist
- python312Packages.llama-index-node-parser-docling
- python312Packages.llama-index-node-parser-docling.dist
- python312Packages.llama-index-readers-database
- python312Packages.llama-index-readers-database.dist
- python312Packages.llama-index-readers-docling
- python312Packages.llama-index-readers-docling.dist
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-json
- python312Packages.llama-index-readers-json.dist
- python312Packages.llama-index-readers-llama-parse
- python312Packages.llama-index-readers-llama-parse.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index-readers-twitter
- python312Packages.llama-index-readers-twitter.dist
- python312Packages.llama-index-readers-txtai
- python312Packages.llama-index-readers-txtai.dist
- python312Packages.llama-index-readers-weather
- python312Packages.llama-index-readers-weather.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index-vector-stores-google
- python312Packages.llama-index-vector-stores-google.dist
- python312Packages.llama-index-vector-stores-milvus
- python312Packages.llama-index-vector-stores-milvus.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-index-vector-stores-qdrant.dist
- python312Packages.llama-index.dist
- python312Packages.llama-parse
- python312Packages.llama-parse.dist
- python312Packages.marimo
- python312Packages.marimo.dist
- python312Packages.meshtastic
- python312Packages.meshtastic.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.narwhals
- python312Packages.narwhals.dist
- python312Packages.nbsmoke
- python312Packages.nbsmoke.dist
- python312Packages.neurokit2
- python312Packages.neurokit2.dist
- python312Packages.niaarm
- python312Packages.niaarm.dist
- python312Packages.nipype
- python312Packages.nipype.dist
- python312Packages.niworkflows
- python312Packages.niworkflows.dist
- python312Packages.optuna
- python312Packages.optuna-dashboard
- python312Packages.optuna-dashboard.dist
- python312Packages.optuna.dist
- python312Packages.pandantic
- python312Packages.pandantic.dist
- python312Packages.pandas-stubs
- python312Packages.pandas-stubs.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.panel
- python312Packages.panel.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.plopp
- python312Packages.plopp.dist
- python312Packages.plotly
- python312Packages.plotly.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.pybids
- python312Packages.pybids.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pyreadstat
- python312Packages.pyreadstat.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.sasmodels
- python312Packages.sasmodels.dist
- python312Packages.scikit-tda
- python312Packages.scikit-tda.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python312Packages.skops
- python312Packages.skops.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.skytemple-dtef
- python312Packages.skytemple-dtef.dist
- python312Packages.skytemple-files
- python312Packages.skytemple-files.dist
- python312Packages.skytemple-ssb-debugger
- python312Packages.skytemple-ssb-debugger.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.spacy
- python312Packages.spacy-curated-transformers
- python312Packages.spacy-curated-transformers.dist
- python312Packages.spacy-loggers
- python312Packages.spacy-loggers.dist
- python312Packages.spacy-lookups-data
- python312Packages.spacy-lookups-data.dist
- python312Packages.spacy-transformers
- python312Packages.spacy-transformers.dist
- python312Packages.spacy.dist
- python312Packages.sqlframe
- python312Packages.sqlframe.dist
- python312Packages.sqlglot
- python312Packages.sqlglot.dist
- python312Packages.st-pages
- python312Packages.st-pages.dist
- python312Packages.streamlit
- python312Packages.streamlit.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.synergy
- python312Packages.synergy.dist
- python312Packages.templateflow
- python312Packages.templateflow.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.textacy
- python312Packages.textacy.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.vega
- python312Packages.vega.dist
- python312Packages.wandb
- python312Packages.wandb.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.altair
- python313Packages.altair.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.backtesting
- python313Packages.backtesting.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.bokeh
- python313Packages.bokeh.dist
- python313Packages.bumps
- python313Packages.bumps.dist
- python313Packages.chart-studio
- python313Packages.chart-studio.dist
- python313Packages.coiled
- python313Packages.coiled.dist
- python313Packages.compressai
- python313Packages.compressai.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-components.dist
- python313Packages.dash-bootstrap-templates
- python313Packages.dash-bootstrap-templates.dist
- python313Packages.dash.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.fmpy
- python313Packages.fmpy.dist
- python313Packages.formulaic
- python313Packages.formulaic.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.holistic-trace-analysis
- python313Packages.holistic-trace-analysis.dist
- python313Packages.holoviews
- python313Packages.holoviews.dist
- python313Packages.hvplot
- python313Packages.hvplot.dist
- python313Packages.ibis-framework
- python313Packages.ibis-framework.dist
- python313Packages.igraph
- python313Packages.igraph.dist
- python313Packages.intake
- python313Packages.intake.dist
- python313Packages.iplotx
- python313Packages.iplotx.dist
- python313Packages.itables
- python313Packages.itables.dist
- python313Packages.jupysql
- python313Packages.jupysql.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.lifelines
- python313Packages.lifelines.dist
- python313Packages.linearmodels
- python313Packages.linearmodels.dist
- python313Packages.livelossplot
- python313Packages.livelossplot.dist
- python313Packages.llama-cloud-services
- python313Packages.llama-cloud-services.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-core
- python313Packages.llama-index-core.dist
- python313Packages.llama-index-embeddings-gemini
- python313Packages.llama-index-embeddings-gemini.dist
- python313Packages.llama-index-embeddings-google
- python313Packages.llama-index-embeddings-google.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-ollama.dist
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai.dist
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neo4j.dist
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-graph-stores-neptune.dist
- python313Packages.llama-index-indices-managed-llama-cloud
- python313Packages.llama-index-indices-managed-llama-cloud.dist
- python313Packages.llama-index-legacy
- python313Packages.llama-index-legacy.dist
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-ollama.dist
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-llms-openai-like.dist
- python313Packages.llama-index-llms-openai.dist
- python313Packages.llama-index-multi-modal-llms-openai
- python313Packages.llama-index-multi-modal-llms-openai.dist
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-node-parser-docling.dist
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-database.dist
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling.dist
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-json.dist
- python313Packages.llama-index-readers-llama-parse
- python313Packages.llama-index-readers-llama-parse.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-twitter.dist
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-txtai.dist
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-readers-weather.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-google.dist
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-milvus.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-index.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist
- python313Packages.meshtastic
- python313Packages.meshtastic.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.narwhals
- python313Packages.narwhals.dist
- python313Packages.nbsmoke
- python313Packages.nbsmoke.dist
- python313Packages.neurokit2
- python313Packages.neurokit2.dist
- python313Packages.niaarm
- python313Packages.niaarm.dist
- python313Packages.nipype
- python313Packages.nipype.dist
- python313Packages.niworkflows
- python313Packages.niworkflows.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.pandantic
- python313Packages.pandantic.dist
- python313Packages.pandas-stubs
- python313Packages.pandas-stubs.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.panel
- python313Packages.panel.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.plotly
- python313Packages.plotly.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.pyreadstat
- python313Packages.pyreadstat.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.sasmodels
- python313Packages.sasmodels.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.skops
- python313Packages.skops.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.skytemple-dtef
- python313Packages.skytemple-dtef.dist
- python313Packages.skytemple-files
- python313Packages.skytemple-files.dist
- python313Packages.skytemple-ssb-debugger
- python313Packages.skytemple-ssb-debugger.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-curated-transformers.dist
- python313Packages.spacy-loggers
- python313Packages.spacy-loggers.dist
- python313Packages.spacy-lookups-data
- python313Packages.spacy-lookups-data.dist
- python313Packages.spacy-transformers
- python313Packages.spacy-transformers.dist
- python313Packages.spacy.dist
- python313Packages.sqlframe
- python313Packages.sqlframe.dist
- python313Packages.sqlglot
- python313Packages.sqlglot.dist
- python313Packages.st-pages
- python313Packages.st-pages.dist
- streamlit (python313Packages.streamlit)
- streamlit.dist (python313Packages.streamlit.dist)
- python313Packages.synergy
- python313Packages.synergy.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.vega
- python313Packages.vega.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- quark-engine
- quark-engine.dist
- rembg
- rembg.dist
- supergee
- theharvester
- theharvester.dist
- tocpdf
- tocpdf.dist
- tts
- tts.dist
- unbook
- unstructured-api
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-piper
- wyoming-piper.dist

  :white_check_mark: 58 packages built:

- acquire (python313Packages.acquire)
- acquire.dist (python313Packages.acquire.dist)
- duckdb
- duckdb.dev
- duckdb.lib
- harlequin
- harlequin.dist
- open-webui
- open-webui.dist
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python312Packages.dissect-cobaltstrike
- python312Packages.dissect-cobaltstrike.dist
- python312Packages.duckdb
- python312Packages.duckdb-engine
- python312Packages.duckdb-engine.dist
- python312Packages.duckdb.dist
- python312Packages.flow-record
- python312Packages.flow-record.dist
- python312Packages.frictionless
- python312Packages.frictionless.dist
- python312Packages.lancedb
- python312Packages.lancedb.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.pylance
- python312Packages.pylance.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python312Packages.wacz
- python312Packages.wacz.dist
- python313Packages.dissect
- python313Packages.dissect-cobaltstrike
- python313Packages.dissect-cobaltstrike.dist
- python313Packages.dissect-target
- python313Packages.dissect-target.dist
- python313Packages.dissect.dist
- python313Packages.duckdb
- python313Packages.duckdb-engine
- python313Packages.duckdb-engine.dist
- python313Packages.duckdb.dist
- python313Packages.flow-record
- python313Packages.flow-record.dist
- python313Packages.frictionless
- python313Packages.frictionless.dist
- python313Packages.lancedb
- python313Packages.lancedb.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.pylance
- python313Packages.pylance.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- vimPlugins.nvim-dbee

---

Error logs: `x86_64-linux`

python312Packages.sqlglot
<pre>           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_executor.py:8: in &lt;module&gt;
    import numpy as np
E   ModuleNotFoundError: No module named &#x27;numpy&#x27;
___________________ ERROR collecting tests/test_optimizer.py ___________________
ImportError while importing test module &#x27;/build/source/tests/test_optimizer.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/27fr7ynpilzb7rzmay73g905jbl8br4a-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_optimizer.py:7: in &lt;module&gt;
    from pandas.testing import assert_frame_equal
E   ModuleNotFoundError: No module named &#x27;pandas&#x27;
=========================== short test summary info ============================
ERROR tests/dialects/test_bigquery.py
ERROR tests/test_executor.py
ERROR tests/test_optimizer.py
!!!!!!!!!!!!!!!!!!! Interrupted: 3 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 3 errors in 5.17s ===============================</pre>

python313Packages.sqlglot
<pre>           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_executor.py:8: in &lt;module&gt;
    import numpy as np
E   ModuleNotFoundError: No module named &#x27;numpy&#x27;
___________________ ERROR collecting tests/test_optimizer.py ___________________
ImportError while importing test module &#x27;/build/source/tests/test_optimizer.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_optimizer.py:7: in &lt;module&gt;
    from pandas.testing import assert_frame_equal
E   ModuleNotFoundError: No module named &#x27;pandas&#x27;
=========================== short test summary info ============================
ERROR tests/dialects/test_bigquery.py
ERROR tests/test_executor.py
ERROR tests/test_optimizer.py
!!!!!!!!!!!!!!!!!!! Interrupted: 3 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 3 errors in 7.27s ===============================</pre>
