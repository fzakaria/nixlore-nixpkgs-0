From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] dotnet: improve package fallbacks #480456
Date: Fri, 16 Jan 2026 15:13:16 +0000
Message-ID: <480711.c3760503981@nixpkgs.nixlore.dev>
In-Reply-To: <480711@nixpkgs.nixlore.dev>
References: <480711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480711#issuecomment-3760503981
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480711`
Commit: `3568523a63c406f6c1823feafdfe19e742359d3c`

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- celeste64
- grayjay
- osu-lazer
- pbm
- python312Packages.pythonnet
- python312Packages.pythonnet.dist
- python313Packages.pythonnet
- python313Packages.pythonnet.dist

  :x: 5 packages failed to build:

- jackett
- python312Packages.clr-loader
- python312Packages.clr-loader.dist
- python313Packages.clr-loader
- python313Packages.clr-loader.dist

  :white_check_mark: 125 packages built:

- alttpr-opentracker
- assetripper
- audiothekar
- avalonia
- avalonia-ilspy
- azure-artifacts-credprovider
- azure-functions-core-tools
- bicep-lsp
- blendfarm
- bms-to-osu
- boogie (dotnetPackages.Boogie)
- bs-manager
- btcpayserver
- btcpayserver-altcoins
- cavalier
- certdump
- ciderpress2
- clps2c-compiler
- csharpier
- csharprepl
- cyclonedx-cli
- dafny
- denaro
- dependency-track
- discordchatexporter-cli
- docfx
- dotnet-ef
- dotnet-outdated
- dotnetCorePackages.generate-dotnet-sdk
- eddie
- eventstore
- everest
- fable
- famistudio
- fantomas
- formula
- fsautocomplete
- galaxy-buds-client
- garnet
- gh-gei
- git-credential-manager
- github-runner
- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_5.godot-mono, godot_4-mono, godot_4_5-mono)
- godot-mono.debug (godotPackages.godot-mono.debug, godotPackages_4.godot-mono.debug, godotPackages_4_5.godot-mono.debug, godot_4-mono.debug, godot_4_5-mono.debug)
- godot-mono.man (godotPackages.godot-mono.man, godotPackages_4.godot-mono.man, godotPackages_4_5.godot-mono.man, godot_4-mono.man, godot_4_5-mono.man)
- godot_4_3-mono (godotPackages_4_3.godot-mono)
- godot_4_3-mono.debug (godotPackages_4_3.godot-mono.debug)
- godot_4_3-mono.man (godotPackages_4_3.godot-mono.man)
- godot_4_4-mono (godotPackages_4_4.godot-mono)
- godot_4_4-mono.debug (godotPackages_4_4.godot-mono.debug)
- godot_4_4-mono.man (godotPackages_4_4.godot-mono.man)
- hedgemodmanager
- ilspycmd
- imewlconverter
- inklecate
- juniper
- knossosnet
- kryptor
- liborbispkg-pkgtool
- lubelogger
- mesen
- min-ed-launcher
- mqttmultimeter
- msbuild
- msbuild-structured-log-viewer
- msgraph-cli
- nbxplorer
- netcoredbg
- networkminer
- obj2tiles
- olympus
- olympus-unwrapped
- omnisharp-roslyn
- opentabletdriver
- openutau
- pinta
- pixieditor
- prowlarr
- ps2patchelf
- ps3-disc-dumper
- pupdate
- qbittorrent-cli
- radarr
- retrospy
- roslyn
- roslyn-ls
- rzls
- sbom-tool
- scarab
- seq-cli
- skeditor
- slsk-batchdl
- slskd
- smtp4dev
- sonarr
- space-station-14-launcher
- spotlight-downloader
- steam-lancache-prefill
- tagger
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.nuget-deps.derivation
- tests.dotnet.nuget-deps.json-file
- tests.dotnet.nuget-deps.list
- tests.dotnet.nuget-deps.nix-file
- tests.dotnet.nuget-deps.null
- tests.dotnet.project-references
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.structured-attrs.no-structured-attrs
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.dotnet.use-dotnet-from-env.without-fallback
- tone
- torrentstream
- upgrade-assistant
- v2rayn
- vrcadvert
- vscode-extensions.ms-azuretools.vscode-bicep
- wasabibackend
- wheelwizard
- wiseunpacker
- yafc-ce

---

Error logs: `x86_64-linux`

jackett
<pre>  Passed should_combine_uri(&quot;abc://host.com:8080/root/api/&quot;,&quot;relative/path&quot;,&quot;abc://host.com:8080/root/api/relative/path&quot;) [&lt; 1 ms]
  Passed should_combine_uri(&quot;abc://host.com:8080/root/api/&quot;,&quot;/relative/path&quot;,&quot;abc://host.com:8080/relative/path&quot;) [&lt; 1 ms]
  Passed should_combine_uri(&quot;abc://host.com:8080/root/api/&quot;,&quot;//otherhost.com/path&quot;,&quot;abc://otherhost.com/path&quot;) [&lt; 1 ms]
  Passed should_combine_uri(&quot;abc://host.com:8080/root/api/&quot;,&quot;abc://otherhost.com/api/path&quot;,&quot;abc://otherhost.com/api/path&quot;) [&lt; 1 ms]
  Passed should_parse(&quot;abc://my_host.com:8080/root/api/&quot;) [&lt; 1 ms]
  Passed should_parse(&quot;abc://my_host.com:8080//root/api/&quot;) [&lt; 1 ms]
  Passed should_parse(&quot;abc://my_host.com:8080/root//api/&quot;) [&lt; 1 ms]
  Passed should_parse(&quot;abc://[::1]:8080/root//api/&quot;) [&lt; 1 ms]
NUnit Adapter 4.5.0.0: Test execution complete
  Passed Should_be_able_to_encrypt_and_decrypt [43 ms]
  Passed Default_data_folder_is_correct [5 ms]
  Passed should_clean_message(&quot;WebClient(HttpWebClient2).GetResultAsync(Method: POST Url: https://some-site.org/takelogin.php PostData: {username=mySecret, password=mySecret} RawBody: )&quot;) [88 ms]
  Passed should_clean_message(&quot;WebClient(HttpWebClient2).GetResultAsync(Method: GET Url: https://www.sharewood.tv/api/2b51db35e1910123321025a12b9933d2/last-torrents?)&quot;) [2 ms]
  Passed should_clean_message(&quot;https://example.org/rss/torrents?rsskey=2b51db35e1910123321025a12b9933d2&amp;search=&quot;) [3 ms]

Test Run Failed.
Total tests: 240
     Passed: 238
     Failed: 2
 Total time: 11.1096 Seconds</pre>

python312Packages.clr-loader
<pre>/nix/store/swzvmdik2lda6awycb9mvvgj7rxh01va-python3-3.12.12/lib/python3.12/multiprocessing/popen_spawn_posix.py:32: in __init__
    super().__init__(process_obj)
/nix/store/swzvmdik2lda6awycb9mvvgj7rxh01va-python3-3.12.12/lib/python3.12/multiprocessing/popen_fork.py:19: in __init__
    self._launch(process_obj)
/nix/store/swzvmdik2lda6awycb9mvvgj7rxh01va-python3-3.12.12/lib/python3.12/multiprocessing/popen_spawn_posix.py:47: in _launch
    reduction.dump(process_obj, fp)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=738 initial&gt;
file = &lt;_io.BytesIO object at 0x7ffff624e890&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x7ffff6562c00&gt;: it&#x27;s not the same object as test_common.example_netstandard

/nix/store/swzvmdik2lda6awycb9mvvgj7rxh01va-python3-3.12.12/lib/python3.12/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x7fff...
============= 1 failed, 2 passed, 3 skipped, 4 deselected in 3.73s =============</pre>

python313Packages.clr-loader
<pre>/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/lib/python3.13/multiprocessing/popen_spawn_posix.py:32: in __init__
    super().__init__(process_obj)
/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/lib/python3.13/multiprocessing/popen_fork.py:20: in __init__
    self._launch(process_obj)
/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/lib/python3.13/multiprocessing/popen_spawn_posix.py:47: in _launch
    reduction.dump(process_obj, fp)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=737 initial&gt;
file = &lt;_io.BytesIO object at 0x7ffff6361030&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x7ffff6666d40&gt;: it&#x27;s not the same object as test_common.example_netstandard

/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/lib/python3.13/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x7fff...
============= 1 failed, 2 passed, 3 skipped, 4 deselected in 3.80s =============</pre>
