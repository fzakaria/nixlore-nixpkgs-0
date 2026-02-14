From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] applyPatches: to extendMkDerivation, fix meta.position [v2]
Date: Sat, 14 Feb 2026 13:32:48 +0000
Message-ID: <489874.c3901924668@nixpkgs.nixlore.dev>
In-Reply-To: <489874@nixpkgs.nixlore.dev>
References: <489874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489874#issuecomment-3901924668
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 489874`
Commit: `3e2365433ee72bad73717d164b7fd7749082bce3`

---
### `x86_64-linux`

  :x: 25 packages failed to build:

- envoy
- pomerium
- proxysql
- python314Packages.blackjax
- python314Packages.blackjax.dist
- python314Packages.cvxpy
- python314Packages.cvxpy.dist
- python314Packages.jaxopt
- python314Packages.jaxopt.dist
- python314Packages.pepit
- python314Packages.pepit.dist
- python314Packages.qutip
- python314Packages.qutip.dist
- sbclPackages.buildnode
- sbclPackages.buildnode-xhtml
- sbclPackages.cl-ana
- sbclPackages.cl-csv
- sbclPackages.cl-interpol
- sbclPackages.css-selectors
- sbclPackages.css-selectors-simple-tree
- sbclPackages.css-selectors-stp
- sbclPackages.data-table
- sbclPackages.gsll
- sbclPackages.lisp-unit2
- sbclPackages.mgl

  :white_check_mark: 538 packages built:

- OVMF
- OVMF-cloud-hypervisor
- OVMF-cloud-hypervisor.fd
- OVMF.fd
- OVMFFull
- OVMFFull.fd
- _2ship2harkinian
- adoptopenjdk-icedtea-web
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aitrack
- alpaca
- appvm
- babeldoc
- babeldoc.dist
- box2d
- calibre
- calibre-no-speech
- cemu
- collectd
- comaps
- convertx
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- crow-translate
- dartsim
- dawarich
- deface
- deface.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- edgetx
- edk2
- edk2-uefi-shell
- envision
- etcd (etcd_3_6)
- exo
- exo.dist
- fdroidserver
- fdroidserver.dist
- field-monitor
- firefox-beta-unwrapped
- firefox-beta-unwrapped.debug
- firefox-beta-unwrapped.symbols
- firefox-devedition-unwrapped
- firefox-devedition-unwrapped.debug
- firefox-devedition-unwrapped.symbols
- firefox-unwrapped
- firefox-unwrapped.debug
- firefox-unwrapped.symbols
- firefoxpwa
- frigate
- gnome-boxes
- goldboot
- hieroglyphic
- hns
- hns.dist
- ieda
- imgui
- imgui-file-dialog
- imgui-file-dialog.dev
- imgui.lib
- immich-machine-learning
- immich-machine-learning.dist
- imnodes
- imnodes.dev
- implot
- kikoplay
- kraft
- lacus
- lacus.dist
- libguestfs (python313Packages.guestfs)
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- libnvidia-container
- librenms
- librewolf-unwrapped
- librewolf-unwrapped.debug
- libvirt
- libvirt-dbus
- libvirt-dbus.man
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- libvmi
- libvmi.dev
- libvmi.lib
- livecaptions
- maa-assistant-arknights
- maa-cli
- magika (python313Packages.magika)
- magika-cli
- magika.dist (python313Packages.magika.dist)
- mastodon
- mgmt
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- minikube
- monado
- newelle
- obs-studio-plugins.obs-backgroundremoval
- ocamlPackages.gettext-camomile
- ocamlPackages.gettext-stub
- ocamlPackages.ocaml_gettext
- ocamlPackages.ocaml_libvirt
- ocamlPackages.owl
- ocamlPackages.owl-base
- ocamlPackages_latest.gettext-camomile
- ocamlPackages_latest.gettext-stub
- ocamlPackages_latest.ocaml_gettext
- ocamlPackages_latest.ocaml_libvirt
- ocamlPackages_latest.owl
- ocamlPackages_latest.owl-base
- onnxruntime
- onnxruntime.debug
- onnxruntime.dev
- onnxruntime.dist
- open-webui
- open-webui.dist
- openseeface
- opentrack
- owocr
- owocr.dist
- perlPackages.SysVirt (perl5Packages.SysVirt)
- perlPackages.SysVirt.devdoc (perl5Packages.SysVirt.devdoc)
- piper-phonemize
- piper-tts
- piper-tts.dist
- podman-bootc
- pods
- prometheus-libvirt-exporter
- prowlarr
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.blackjax
- python313Packages.blackjax.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.cvxpy
- python313Packages.cvxpy.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.dartsim
- python313Packages.deepface
- python313Packages.deepface.dist
- python313Packages.distrax
- python313Packages.distrax.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.edward
- python313Packages.edward.dist
- python313Packages.evosax
- python313Packages.evosax.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.fastembed
- python313Packages.fastembed.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.flax
- python313Packages.flax.dist
- python313Packages.flowjax
- python313Packages.flowjax.dist
- python313Packages.gliner
- python313Packages.gliner.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.helium
- python313Packages.helium.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.jaxopt
- python313Packages.jaxopt.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.keras
- python313Packages.keras.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.libvirt
- python313Packages.libvirt.dist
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
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.meeko
- python313Packages.meeko.dist
- python313Packages.mhcflurry
- python313Packages.mhcflurry.dist
- python313Packages.mim-solvers
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mtcnn
- python313Packages.mtcnn.dist
- python313Packages.numpyro
- python313Packages.numpyro.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.onnx-ir
- python313Packages.onnx-ir.dist
- python313Packages.onnxruntime
- python313Packages.onnxruntime.dist
- python313Packages.onnxscript
- python313Packages.onnxscript.dist
- python313Packages.osqp
- python313Packages.osqp.dist
- python313Packages.pepit
- python313Packages.pepit.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.piper-phonemize
- python313Packages.piper-phonemize.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.pytensor
- python313Packages.pytensor.dist
- python313Packages.qpsolvers
- python313Packages.qpsolvers.dist
- python313Packages.qutip
- python313Packages.qutip.dist
- python313Packages.rapidocr
- python313Packages.rapidocr-onnxruntime
- python313Packages.rapidocr-onnxruntime.dist
- python313Packages.rapidocr.dist
- python313Packages.rdkit
- python313Packages.rembg
- python313Packages.rembg.dist
- python313Packages.retinaface
- python313Packages.retinaface.dist
- python313Packages.rlax
- python313Packages.rlax.dist
- python313Packages.scikit-survival
- python313Packages.scikit-survival.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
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
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.tensorflow-probability
- python313Packages.tensorflow-probability.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.textnets
- python313Packages.textnets.dist
- python313Packages.tf2onnx
- python313Packages.tf2onnx.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.tyro
- python313Packages.tyro.dist
- ultralytics (python313Packages.ultralytics)
- ultralytics.dist (python313Packages.ultralytics.dist)
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.vqgan-jax
- python313Packages.vqgan-jax.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python313Packages.waymax
- python313Packages.waymax.dist
- xen (python313Packages.xen)
- xen.boot (python313Packages.xen.boot)
- xen.dev (python313Packages.xen.dev)
- xen.doc (python313Packages.xen.doc)
- xen.man (python313Packages.xen.man)
- python314Packages.dartsim
- python314Packages.fastembed
- python314Packages.fastembed.dist
- python314Packages.faster-whisper
- python314Packages.faster-whisper.dist
- python314Packages.gliner
- python314Packages.gliner.dist
- python314Packages.guestfs
- python314Packages.guestfs.guestfsd
- python314Packages.helium
- python314Packages.helium.dist
- python314Packages.insightface
- python314Packages.insightface.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
- python314Packages.lacuscore
- python314Packages.lacuscore.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.libvirt
- python314Packages.libvirt.dist
- python314Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers.dist
- python314Packages.magika
- python314Packages.magika.dist
- python314Packages.manifest-ml
- python314Packages.manifest-ml.dist
- python314Packages.markitdown
- python314Packages.markitdown.dist
- python314Packages.meeko
- python314Packages.meeko.dist
- python314Packages.mim-solvers
- python314Packages.onnx-ir
- python314Packages.onnx-ir.dist
- python314Packages.onnxruntime
- python314Packages.onnxruntime.dist
- python314Packages.onnxscript
- python314Packages.onnxscript.dist
- python314Packages.osqp
- python314Packages.osqp.dist
- python314Packages.piper-phonemize
- python314Packages.piper-phonemize.dist
- python314Packages.pypasser
- python314Packages.pypasser.dist
- python314Packages.qpsolvers
- python314Packages.qpsolvers.dist
- python314Packages.rapidocr
- python314Packages.rapidocr-onnxruntime
- python314Packages.rapidocr-onnxruntime.dist
- python314Packages.rapidocr.dist
- python314Packages.rdkit
- python314Packages.rembg
- python314Packages.rembg.dist
- python314Packages.scikit-survival
- python314Packages.scikit-survival.dist
- python314Packages.sentence-transformers
- python314Packages.sentence-transformers.dist
- python314Packages.spacy-loggers
- python314Packages.spacy-loggers.dist
- python314Packages.speechrecognition
- python314Packages.speechrecognition.dist
- python314Packages.tami4edgeapi
- python314Packages.tami4edgeapi.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.ultralytics
- python314Packages.ultralytics.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.wandb
- python314Packages.wandb.dist
- python314Packages.xen
- python314Packages.xen.boot
- python314Packages.xen.dev
- python314Packages.xen.doc
- python314Packages.xen.man
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- quickemu
- quickgui
- quickgui.debug
- quickgui.pubcache
- radarr
- rapidraw
- rembg
- rembg.dist
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_4.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- sbclPackages.cephes
- sbclPackages.cl-cairo2-xlib
- sbclPackages.cl-change-case
- sbclPackages.cl-freetype2
- sbclPackages.cl-fuse
- sbclPackages.cl-fuse-meta-fs
- sbclPackages.cl-liballegro-nuklear
- sbclPackages.cl-ppcre-unicode
- sbclPackages.cl-sat_dot_glucose
- sbclPackages.cl-unicode
- sbclPackages.clack
- sbclPackages.hu_dot_dwim_dot_def_plus_swank
- sbclPackages.hu_dot_dwim_dot_stefil_plus_hu_dot_dwim_dot_def_plus_swank
- sbclPackages.hu_dot_dwim_dot_stefil_plus_swank
- sbclPackages.kons-9
- sbclPackages.magicl
- sbclPackages.polyclot
- sbclPackages.qlot-cli
- sbclPackages.query-fs
- sbclPackages.stefil
- sbclPackages.str
- sbclPackages.swank
- seagoat
- seagoat.dist
- shipwright
- sitespeed-io
- sonarr
- sony-headphones-client
- spaghettikart
- terminusdb
- tests.fetchNextcloudApp.simple-sha256
- tests.fetchNextcloudApp.simple-sha512
- tests.home-assistant-component-tests.tami4
- thunderbird-unwrapped (thunderbird-latest-unwrapped, thunderbirdPackages.thunderbird, thunderbirdPackages.thunderbird-latest)
- thunderbird-unwrapped.debug (thunderbird-latest-unwrapped.debug, thunderbirdPackages.thunderbird-latest.debug, thunderbirdPackages.thunderbird.debug)
- thunderbird-unwrapped.symbols (thunderbird-latest-unwrapped.symbols, thunderbirdPackages.thunderbird-latest.symbols, thunderbirdPackages.thunderbird.symbols)
- tts
- tts.dist
- unbook
- unstructured-api
- vagrant
- vcmi
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- virt-manager
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wivrn
- wyoming-faster-whisper
- wyoming-faster-whisper.dist
- wyoming-piper
- wyoming-piper.dist
- xen-guest-agent
- xrdp
- zammad

---

Error logs: `x86_64-linux`

proxysql
<pre>  CC       ../lib/curlx/libcurltool_la-timeval.lo
  CC       ../lib/curlx/libcurltool_la-version_win32.lo
  CC       ../lib/curlx/libcurltool_la-wait.lo
  CC       ../lib/curlx/libcurltool_la-warnless.lo
  CC       ../lib/curlx/libcurltool_la-winapi.lo
  CC       curl-tool_ca_embed.o
  CCLD     curlinfo
  CCLD     curl
  CCLD     libcurltool.la
make[3]: Leaving directory &#x27;/build/source/deps/curl/curl/src&#x27;
Making all in scripts
make[3]: Entering directory &#x27;/build/source/deps/curl/curl/scripts&#x27;
make[3]: Nothing to be done for &#x27;all&#x27;.
make[3]: Leaving directory &#x27;/build/source/deps/curl/curl/scripts&#x27;
make[3]: Entering directory &#x27;/build/source/deps/curl/curl&#x27;
make[3]: Nothing to be done for &#x27;all-am&#x27;.
make[3]: Leaving directory &#x27;/build/source/deps/curl/curl&#x27;
make[2]: Leaving directory &#x27;/build/source/deps/curl/curl&#x27;
make[1]: Leaving directory &#x27;/build/source/deps&#x27;
make: *** [Makefile:269: build_deps_default] Error 2</pre>

python314Packages.cvxpy
<pre>      used in CVXPY is Fortran (&#x27;F&#x27;) order. This default will change to match NumPy&#x27;s
      default order (&#x27;C&#x27;) in a future version of CVXPY.
      To suppress this warning, please specify the order explicitly.

    problem.solve(gp=True, solver=cp.GLPK_MI, enforce_dpp=True)

cvxpy/tests/test_valinvec2mixedint.py::test_default_argument
  /build/source/cvxpy/tests/test_valinvec2mixedint.py:409: FutureWarning:
      You didn&#x27;t specify the order of the flatten expression. The default order
      used in CVXPY is Fortran (&#x27;F&#x27;) order. This default will change to match NumPy&#x27;s
      default order (&#x27;C&#x27;) in a future version of CVXPY.
      To suppress this warning, please specify the order explicitly.

    problem.solve(solver=cp.GLPK_MI)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED cvxpy/tests/test_problem.py::TestProblem::test_cp_node_count_warn - AssertionError: assert 1 == 0
 +  where 1 = len([&lt;WarningMessage {message : RuntimeWarning(&#x27;invalid value encountered in reduce&#x27;), category : &#x27;RuntimeWarning&#x27;, filena...d6phjqxcvn-python3.14-numpy-2.3.5/lib/python3.14/site-packages/numpy/_core/fromnumeric.py&#x27;, lineno : 86, line : None}&gt;])
=== 1 failed, 1917 passed, 466 skipped, 7 deselected, 442 warnings in 38.62s ===</pre>

sbclPackages.cl-interpol
<pre>;     (CL-INTERPOL::SIGNAL-READER-ERROR &quot;No character for char-code #x~X&quot; NUMBER)
;
; note: deleting unreachable code

; wrote /build/source/util-tmp5GEXGEG5.fasl
; compilation finished in 0:00:00.005
; compiling file &quot;/nix/store/w8xkk5cg2spq45dskwn6fyyk5dfbxzhb-source/alias.lisp&quot; (written 01 JAN 1970 12:00:01 AM):

; wrote /build/source/alias-tmpAR3FSGEY.fasl
; compilation finished in 0:00:00.000
; compiling file &quot;/nix/store/w8xkk5cg2spq45dskwn6fyyk5dfbxzhb-source/read.lisp&quot; (written 01 JAN 1970 12:00:01 AM):

; wrote /build/source/read-tmpJAIDFZTC.fasl
; compilation finished in 0:00:00.057
;
; compilation unit aborted
;   caught 1 fatal ERROR condition
;   printed 1 note
BUILD FAILED: Bug in readtable iterators or concurrent access?</pre>
