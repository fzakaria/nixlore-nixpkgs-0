From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sbom-cve-check: init at 1.3.3
Date: Mon, 17 Aug 2026 06:46:36 +0000
Message-ID: <553463.c5312758833@nixpkgs.nixlore.dev>
In-Reply-To: <553463@nixpkgs.nixlore.dev>
References: <553463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553463#issuecomment-5312758833
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 553463`
Commit: `e1209db53bc23ce034babdadd11bb28f0e27a2ea`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- checkov

  :x: 4 packages failed to build:

- python313Packages.arelle
- python313Packages.arelle-headless
- python314Packages.arelle
- python314Packages.arelle-headless

  :white_check_mark: 141 packages built:

- aider-chat-full
- aider-chat-with-help
- alpaca
- arelle
- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- cardinal
- carla
- changedetection-io
- cwltool
- diodon
- fromager
- ingen
- libayatana-common
- lmms
- lmms-full
- lomiri-qt6.lomiri-app-launch
- lomiri-qt6.lomiri-content-hub
- lomiri-qt6.lomiri-url-dispatcher
- lomiri-qt6.morph-browser
- lomiri.lomiri
- lomiri.lomiri-app-launch
- lomiri.lomiri-calendar-app
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-indicator-network
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-music-app
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-telephony-service
- lomiri.lomiri-url-dispatcher
- lomiri.qtmir
- lomiri.teleports
- lookup-license
- mealie
- open-webui
- pantheon-tweaks
- pantheon.elementary-files
- pantheon.elementary-greeter
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- paperless-ngx
- phonemizer
- pylode
- python313Packages.clu
- python313Packages.csvw
- python313Packages.cwl-upgrader
- python313Packages.cwl-utils
- python313Packages.daft
- python313Packages.dm-sonnet
- python313Packages.extruct
- python313Packages.heudiconv
- python313Packages.kokoro
- python313Packages.langchain-huggingface
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.lookup-license
- python313Packages.manifest-ml
- python313Packages.misaki
- python313Packages.mlcroissant
- python313Packages.nipype
- python313Packages.niworkflows
- python313Packages.owlrl
- python313Packages.phonemizer
- python313Packages.prov
- python313Packages.pyduktape2
- python313Packages.pyoxigraph
- python313Packages.pyrdfa3
- python313Packages.pyshacl
- python313Packages.rdflib
- python313Packages.recipe-scrapers
- python313Packages.sanic-cors
- python313Packages.scancode-toolkit
- python313Packages.schema-salad
- python313Packages.segments
- python313Packages.sentence-transformers
- python313Packages.shacl2code
- python313Packages.spdx-python-model
- python313Packages.spdx-tools
- python313Packages.tensorflow-datasets
- python313Packages.txtai
- python313Packages.types-jsonschema
- python313Packages.zeitgeist
- python314Packages.csvw
- python314Packages.cwl-upgrader
- python314Packages.cwl-utils
- python314Packages.daft
- python314Packages.extruct
- python314Packages.heudiconv
- python314Packages.kokoro
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.lookup-license
- python314Packages.manifest-ml
- python314Packages.misaki
- python314Packages.nipype
- python314Packages.niworkflows
- python314Packages.owlrl
- python314Packages.phonemizer
- python314Packages.prov
- python314Packages.pyduktape2
- python314Packages.pyoxigraph
- python314Packages.pyrdfa3
- python314Packages.pyshacl
- python314Packages.rdflib
- python314Packages.recipe-scrapers
- python314Packages.sanic-cors
- python314Packages.scancode-toolkit
- python314Packages.schema-salad
- python314Packages.segments
- python314Packages.sentence-transformers
- python314Packages.shacl2code
- python314Packages.spdx-python-model
- python314Packages.spdx-tools
- python314Packages.txtai
- python314Packages.types-jsonschema
- zeitgeist (python314Packages.zeitgeist)
- qlever-control
- sbom-compliance-tool
- sbom-cve-check
- strictdoc
- synapse
- tandoor-recipes
- vectorcode
- vimPlugins.vectorcode-nvim
- zrythm

---

Error logs: `x86_64-linux`

python313Packages.arelle
<pre>Traceback (most recent call last):
  File &quot;/nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/lib/python3.13/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/lib/python3.13/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/lib/python3.13/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/lib/python3.13/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for arelle</pre>

python313Packages.arelle-headless
<pre>Traceback (most recent call last):
  File &quot;/nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/lib/python3.13/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/lib/python3.13/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/lib/python3.13/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/lib/python3.13/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for arelle-headless</pre>

python314Packages.arelle
<pre>Traceback (most recent call last):
  File &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for arelle</pre>

python314Packages.arelle-headless
<pre>Traceback (most recent call last):
  File &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for arelle-headless</pre>
