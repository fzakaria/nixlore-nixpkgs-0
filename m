From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Backport 452225 to release 25.05
Date: Fri, 17 Oct 2025 02:34:00 +0000
Message-ID: <452686.c3413547002@nixpkgs.nixlore.dev>
In-Reply-To: <452686@nixpkgs.nixlore.dev>
References: <452686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452686#issuecomment-3413547002
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 452686`
Commit: `8e9020941c66085d7667f51ffb7da33d581f4046`

---
### `aarch64-darwin`

  :fast_forward: 3 packages marked as broken and skipped:

- certdump
- kryptor
- pablodraw

  :x: 3 packages failed to build:

- assetripper
- discordchatexporter-cli
- tests.dotnet.final-attrs.override-modifies-output

  :white_check_mark: 139 packages built:

- ArchiSteamFarm
- autoPatchcilHook
- avalonia-ilspy
- azure-functions-core-tools
- bicep
- bicep-lsp
- bililiverecorder
- blendfarm
- bms-to-osu
- boogie
- btcpayserver
- btcpayserver-altcoins
- bump-my-version (python312Packages.bump-my-version)
- bump-my-version.dist (python312Packages.bump-my-version.dist)
- ciderpress2
- clps2c-compiler
- csharpier
- csharprepl
- cyclonedx-cli
- dafny
- dependency-track
- depotdownloader
- docfx
- dotnet-aspnetcore
- dotnet-aspnetcore.man
- dotnet-aspnetcore_10
- dotnet-aspnetcore_10.man
- dotnet-aspnetcore_9
- dotnet-aspnetcore_9.man
- dotnet-ef
- dotnet-outdated
- dotnet-repl
- dotnet-runtime
- dotnet-runtime.man
- dotnet-runtime_10
- dotnet-runtime_10.man
- dotnet-runtime_9
- dotnet-runtime_9.man
- dotnet-sdk
- dotnet-sdk_10
- dotnet-sdk_10.man
- dotnet-sdk_9
- dotnetCorePackages.aspnetcore_10_0-bin
- dotnetCorePackages.aspnetcore_8_0-bin
- dotnetCorePackages.aspnetcore_9_0-bin
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10.vmr.man
- dotnetCorePackages.dotnet_8.sdk
- dotnetCorePackages.dotnet_8.sdk.man
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.dotnet_8.vmr.man
- dotnetCorePackages.dotnet_9.sdk
- dotnetCorePackages.dotnet_9.sdk.man
- dotnetCorePackages.dotnet_9.vmr
- dotnetCorePackages.dotnet_9.vmr.man
- dotnetCorePackages.runtime_10_0-bin
- dotnetCorePackages.runtime_8_0-bin
- dotnetCorePackages.runtime_9_0-bin
- dotnetCorePackages.sdk_10_0-bin
- dotnetCorePackages.sdk_8_0-bin
- dotnetCorePackages.sdk_8_0_1xx-bin
- dotnetCorePackages.sdk_8_0_3xx
- dotnetCorePackages.sdk_8_0_3xx-bin
- dotnetCorePackages.sdk_9_0-bin
- dotnetCorePackages.sdk_9_0_1xx-bin
- famistudio
- fantomas
- formula
- fsautocomplete
- garnet
- gh-gei
- git-credential-manager
- github-runner
- gitversion
- ilspycmd
- imewlconverter
- jackett
- jellyfin
- juniper
- knossosnet
- libation
- liborbispkg-pkgtool
- lidarr
- lubelogger
- marksman
- mesen
- msbuild-structured-log-viewer
- msgraph-cli
- n-m3u8dl-re
- nbxplorer
- netcoredbg
- obj2tiles
- omnisharp-roslyn
- openutau
- patchcil
- pre-commit
- pre-commit.dist
- prowlarr
- python312Packages.clr-loader
- python312Packages.clr-loader.dist
- python313Packages.bump-my-version
- python313Packages.bump-my-version.dist
- python313Packages.clr-loader
- python313Packages.clr-loader.dist
- radarr
- recyclarr
- rockstarlang
- roslyn-ls
- ryubing
- rzls
- seq-cli
- skeditor
- smtp4dev
- sonarr
- sourcegit
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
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
- tests.writers.simple.fsharpNoNugetDeps
- tone
- torrentstream
- upgrade-assistant
- vrcadvert
- vscode-extensions.ms-azuretools.vscode-bicep
- whisparr
- wiseunpacker
- yafc-ce

---

Error logs: `aarch64-darwin`

assetripper
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
Traceback (most recent call last):
  File &quot;/nix/store/hq2h609hxpq4g4wxicnca5f7y52bcrfp-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 462, in &lt;module&gt;
    with open_elf(interpreter_path) as interpreter:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/v21kg4vm7yy0wflh0avkibz0shk86jn8-python3-3.12.11/lib/python3.12/contextlib.py&quot;, line 137, in __enter__
    return next(self.gen)
           ^^^^^^^^^^^^^^
  File &quot;/nix/store/hq2h609hxpq4g4wxicnca5f7y52bcrfp-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 30, in open_elf
    yield ELFFile(stream)
          ^^^^^^^^^^^^^^^
  File &quot;/nix/store/dsbhiimf9s298nf8h320p0kg5fjmgwl8-python3-3.12.11-env/lib/python3.12/site-packages/elftools/elf/elffile.py&quot;, line 73, in __init__
    self._identify_file()
  File &quot;/nix/store/dsbhiimf9s298nf8h320p0kg5fjmgwl8-python3-3.12.11-env/lib/python3.12/site-packages/elftools/elf/elffile.py&quot;, line 631, in _identify_file
    elf_assert(magic == b&#x27;\x7fELF&#x27;, &#x27;Magic number does not match&#x27;)
  File &quot;/nix/store/dsbhiimf9s298nf8h320p0kg5fjmgwl8-python3-3.12.11-env/lib/python3.12/site-packages/elftools/common/utils.py&quot;, line 80, in elf_assert
    _assert_with_exception(cond, msg, ELFError)
  File &quot;/nix/store/dsbhiimf9s298nf8h320p0kg5fjmgwl8-python3-3.12.11-env/lib/python3.12/site-packages/elftools/common/utils.py&quot;, line 143, in _assert_with_exception
    raise exception_type(msg)
elftools.common.exceptions.ELFError: Magic number does not match</pre>

discordchatexporter-cli
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Executing dotnetConfigureHook
=========  Determining projects to restore...
  Restored /nix/var/nix/builds/nix-11051-2086814564/source/DiscordChatExporter.Cli/DiscordChatExporter.Cli.csproj (in 229 ms).
  Restored /nix/var/nix/builds/nix-11051-2086814564/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj (in 229 ms).
Finished dotnetConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing dotnetBuildHook
==/nix/store/q5hbgmx0l85m6yhx69skvhw53kijgwg3-dotnet-sdk-8.0.415/share/dotnet/sdk/8.0.415/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.RuntimeIdentifierInference.targets(198,38): error MSB4184: The expression &quot;[MSBuild]::VersionLessThan(&#x27;&#x27;, 6.0)&quot; cannot be evaluated. Version string was not in a correct format. [/nix/var/nix/builds/nix-11051-2086814564/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj]

Build FAILED.

/nix/store/q5hbgmx0l85m6yhx69skvhw53kijgwg3-dotnet-sdk-8.0.415/share/dotnet/sdk/8.0.415/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.RuntimeIdentifierInference.targets(198,38): error MSB4184: The expression &quot;[MSBuild]::VersionLessThan(&#x27;&#x27;, 6.0)&quot; cannot be evaluated. Version string was not in a correct format. [/nix/var/nix/builds/nix-11051-2086814564/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:00.95</pre>

tests.dotnet.final-attrs.override-modifies-output
<pre>Checking:
buildDotnetModule produces the expected output when called with a recursive function
--- /nix/store/lwrar0fif6gv9xil9phbr14jzpkz0db5-dotnet-final-attrs-test-override-rec-output
+++ /nix/store/g7wrgvsf205vvg4s0v1i66wffw3dav21-overridden-copyright.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 33        	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,17	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,17	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/g7wrgvsf205vvg4s0v1i66wffw3dav21-overridden-copyright.txt
-: unexpected, at /nix/store/lwrar0fif6gv9xil9phbr14jzpkz0db5-dotnet-final-attrs-test-override-rec-output</pre>
