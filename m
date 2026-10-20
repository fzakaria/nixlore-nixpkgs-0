From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_27: 1.27.2 -> 1.27.3
Date: Tue, 20 Oct 2026 12:01:41 +0000
Message-ID: <576202.c6290372506@nixpkgs.nixlore.dev>
In-Reply-To: <576202@nixpkgs.nixlore.dev>
References: <576202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576202#issuecomment-6290372506
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

none of these are regressions. the go team has historically responded somewhat slowly to review requests, and this seems pretty low risk, so just sending it.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576202 --checkout commit`
Commit: `e666c2b24f9fbf7274b4d5caadc1f54cfb0c3dbb`

---
### `x86_64-linux`

  ❌ 5 packages failed to build:

- alpaca
- newelle
- libretranslate
- python313Packages.libretranslate
- python314Packages.libretranslate

  ✅ 240 packages built:

- aider-chat-full
- atlantis
- authelia
- autobrr
- beszel
- blowfish-tools
- circleci-cli
- cloudflared
- coder
- croc
- crush
- d2
- ddev
- dnscontrol
- entire
- evcc
- gh (github-cli)
- gh-contribs
- gh-dash
- gh-enhance
- gh-f
- gh-gonest
- gh-notify
- gh-signoff
- ghtkn
- aider-chat-with-help
- git-team
- ghui
- gitea-mcp-server
- gitfetch
- glab-tui
- glance
- go-arch-lint
- gitea
- go-camo
- go-hass-agent
- go-mockery
- go-mockery_2
- go_1_27 (go_latest)
- gocron
- godevccu
- gogcli
- golangci-lint
- golangci-lint-langserver
- gopls
- gopodder
- govulncheck
- gsd
- hugo
- immich-kiosk
- jjui
- k0sctl
- ktailctl
- kubernetes-polaris
- kubesec
- kuma
- kuma-cp (kumactl)
- kuma-dp
- kuma-experimental
- lazytrivy
- go-away
- llama-swap
- llama-swap-minimal
- matcha
- memogram
- memos
- navidrome
- nerva
- netdata
- netdataCloud
- nhost-cli
- octorus
- omnictl
- openbaoPlugins.auth-aws
- openbaoPlugins.auth-azure
- openbaoPlugins.auth-gcp
- openbaoPlugins.auth-github
- openbaoPlugins.database-mongodb
- openbao
- openbaoPlugins.kms-alicloud
- openbaoPlugins.kms-aws
- openbaoPlugins.kms-azure
- openbaoPlugins.kms-gcp
- openbaoPlugins.kms-oci
- openbaoPlugins.kms-ovhcloud
- openbaoPlugins.kms-pkcs11
- openbaoPlugins.kms-tcloudpublic
- openbaoPlugins.secrets-aws
- openbaoPlugins.secrets-azure
- openbaoPlugins.secrets-consul
- openbaoPlugins.secrets-gcp
- openbaoPlugins.secrets-gcpkms
- openbaoPlugins.secrets-nomad
- osv-scanner
- opentofu
- owocr
- pinact
- pocket-id
- pokego
- postfix-tlspol
- prometheus-nvidia-gpu-exporter
- home-assistant-custom-components.homematicip_local
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.cltk
- python313Packages.fireworks-ai
- python313Packages.fastai
- python313Packages.k-diffusion
- python313Packages.langchain-fireworks
- python313Packages.kokoro
- python313Packages.llama-cloud
- python313Packages.llama-index
- python313Packages.llama-index-core
- python313Packages.llama-index-cli
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.pysbd
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-loggers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.torchtitan
- python313Packages.translatehtml
- python313Packages.wandb
- python314Packages.aiohomematic
- python314Packages.aiohomematic-config
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.cltk
- python314Packages.fastai
- python314Packages.fireworks-ai
- python314Packages.k-diffusion
- python314Packages.kokoro
- python314Packages.langchain-fireworks
- paperless-ngx
- python313Packages.skrl
- python314Packages.llama-index-core
- python314Packages.llama-index-embeddings-google-genai
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-cli
- python314Packages.llama-index-embeddings-ollama
- python314Packages.llama-index-embeddings-openai
- python314Packages.llama-index-embeddings-openai-like
- python314Packages.llama-index-graph-stores-neo4j
- python314Packages.llama-index-legacy
- python314Packages.llama-index-graph-stores-neptune
- python314Packages.llama-index-llms-ollama
- python314Packages.llama-index-llms-openai
- python314Packages.llama-index-llms-openai-like
- python314Packages.llama-index-readers-database
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-json
- python314Packages.llama-index-readers-s3
- python314Packages.llama-index-readers-twitter
- python314Packages.llama-index-readers-txtai
- python314Packages.llama-index-readers-weather
- python314Packages.llama-index-readers-docling
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.llama-index-vector-stores-google
- python314Packages.llama-index
- python314Packages.llama-index-vector-stores-milvus
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.llama-index-vector-stores-qdrant
- python314Packages.pysbd
- python314Packages.openccu-loom-client
- python314Packages.spacy
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-loggers
- python314Packages.spacy-lookups-data
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.spacy-transformers
- python314Packages.textnets
- python314Packages.torchtitan
- python314Packages.textacy
- python314Packages.wandb
- python314Packages.translatehtml
- remark42
- qui
- roadrunner
- silo
- sesh
- sshwifty
- supervisord
- tailcat
- tailscale
- tailscale-gitops-pusher
- tailscale-nginx-auth
- telegraf
- tempo
- terraform
- terraform-providers.charpand_openprovider
- timoni
- python314Packages.skrl
- trayscale
- trivy
- unpackerr
- upbrr
- updatecli
- victorialogs
- victoriametrics
- t3code
- vlagent
- vmagent
- wakapi
- woodpecker-agent
- woodpecker-cli
- woodpecker-server
- xray
- ycmd
- vikunja
- z-library-desktop
- tinygo

---

alpaca
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Removing /nix/store/3qlzszcjr6yccvhg6w78cgik0h1qls55-alpaca-9.2.5/share/icons/hicolor/icon-theme.cache
Running phase: mimeinfoPreFixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;mimeinfoPreFixupPhase&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/3qlzszcjr6yccvhg6w78cgik0h1qls55-alpaca-9.2.5
checking for references to /build/ in /nix/store/3qlzszcjr6yccvhg6w78cgik0h1qls55-alpaca-9.2.5...
patching script interpreter paths in /nix/store/3qlzszcjr6yccvhg6w78cgik0h1qls55-alpaca-9.2.5
/nix/store/3qlzszcjr6yccvhg6w78cgik0h1qls55-alpaca-9.2.5/bin/alpaca_search_provider: interpreter directive changed from &quot;#!/usr/bin/python3&quot; to &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3&quot;
stripping (with command strip and flags -S -p) in /nix/store/3qlzszcjr6yccvhg6w78cgik0h1qls55-alpaca-9.2.5/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/3qlzszcjr6yccvhg6w78cgik0h1qls55-alpaca-9.2.5/bin/alpaca&#x27;...
&lt;stdin&gt;: In function ‘main’:
&lt;stdin&gt;:62:6: error: #error makeCWrapper: Unknown argument ${gappsWrapperArgs[@]}
&lt;stdin&gt;:63:6: error: #error makeCWrapper: Unknown argument --prefix PATH : /nix/store/zn3r9nllhmi06dv2nsmnm5g63ha43i8d-xdg-utils-1.2.1/bin:/nix/store/md39cbfcxl0p8mzm2hi91bkv53fkjs2s-ollama-0.40.4/bin</pre>

newelle
<pre>Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Removing /nix/store/c1385j6dpnqi1cfxcyl0i6w8ilkg41gj-newelle-1.5.0/share/icons/hicolor/icon-theme.cache
Running phase: mimeinfoPreFixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;mimeinfoPreFixupPhase&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/c1385j6dpnqi1cfxcyl0i6w8ilkg41gj-newelle-1.5.0
checking for references to /build/ in /nix/store/c1385j6dpnqi1cfxcyl0i6w8ilkg41gj-newelle-1.5.0...
patching script interpreter paths in /nix/store/c1385j6dpnqi1cfxcyl0i6w8ilkg41gj-newelle-1.5.0
stripping (with command strip and flags -S -p) in /nix/store/c1385j6dpnqi1cfxcyl0i6w8ilkg41gj-newelle-1.5.0/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/c1385j6dpnqi1cfxcyl0i6w8ilkg41gj-newelle-1.5.0/bin/newelle&#x27;...
&lt;stdin&gt;: In function ‘main’:
&lt;stdin&gt;:62:6: error: #error makeCWrapper: Unknown argument ${gappsWrapperArgs[@]}
&lt;stdin&gt;:63:6: error: #error makeCWrapper: Unknown argument --prefix PATH : /nix/store/igq021mih1grnxs4ipd2d6v8ivg27sr1-lsb_release/bin:/nix/store/kwyi4bq5s2qgwbhz6cs4gjy57c2zdxws-bash-interactive-5.3p20/bin:/nix/store/9qh7i54hk78czcdvxwd78q4i1idc9mc3-ffmpeg-9.0.2-bin/bin</pre>
