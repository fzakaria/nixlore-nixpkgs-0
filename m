From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero-mcp-server: init at 0.6.2
Date: Thu, 19 Mar 2026 16:13:09 +0000
Message-ID: <501295.c4091364994@nixpkgs.nixlore.dev>
In-Reply-To: <501295@nixpkgs.nixlore.dev>
References: <501295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501295#issuecomment-4091364994
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501295`
Commit: [`fe684216c9bb5e0e8bb2130e2daf54891a1f6f11`](https://github.com/NixOS/nixpkgs/commit/fe684216c9bb5e0e8bb2130e2daf54891a1f6f11) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe684216c9bb5e0e8bb2130e2daf54891a1f6f11..pull/501295/head))
Merge: [`28e19155d026c0daf0c711f6d842973f4440da22`](https://github.com/NixOS/nixpkgs/commit/28e19155d026c0daf0c711f6d842973f4440da22)

Logs: https://github.com/yzx9/nixpkgs-review-gha/actions/runs/23295095871

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.pyzotero
- python313Packages.pyzotero.dist
- python314Packages.pyzotero
- python314Packages.pyzotero.dist
- zotero-mcp
- zotero-mcp.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- zotero-mcp
- zotero-mcp.dist

  :white_check_mark: 4 packages built:

- python313Packages.pyzotero
- python313Packages.pyzotero.dist
- python314Packages.pyzotero
- python314Packages.pyzotero.dist

---

Error logs: `aarch64-linux`

zotero-mcp
<pre>/nix/store/2s1iwssfv3kiikq366iav3wxvd5kavrb-zotero-mcp-0.1.4/lib/python3.13/site-packages/zotero_mcp/setup_helper.py: interpreter directive changed from &quot;#!/usr/bin/env python&quot; to &quot;/nix/store/jbxc3f1gbnnx5wwhby9z56w95k44n0sw-python3-3.13.12/bin/python&quot;
stripping (with command strip and flags -S -p) in  /nix/store/2s1iwssfv3kiikq366iav3wxvd5kavrb-zotero-mcp-0.1.4/lib /nix/store/2s1iwssfv3kiikq366iav3wxvd5kavrb-zotero-mcp-0.1.4/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/fmp9v6413qkjd90n7f00mc2cliw2y5a0-zotero-mcp-0.1.4-dist
checking for references to /build/ in /nix/store/fmp9v6413qkjd90n7f00mc2cliw2y5a0-zotero-mcp-0.1.4-dist...
patching script interpreter paths in /nix/store/fmp9v6413qkjd90n7f00mc2cliw2y5a0-zotero-mcp-0.1.4-dist
Rewriting #!/nix/store/jbxc3f1gbnnx5wwhby9z56w95k44n0sw-python3-3.13.12/bin/python3.13 to #!/nix/store/jbxc3f1gbnnx5wwhby9z56w95k44n0sw-python3-3.13.12
wrapping `/nix/store/2s1iwssfv3kiikq366iav3wxvd5kavrb-zotero-mcp-0.1.4/bin/zotero-mcp&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.1.4 in the output of the command /nix/store/2s1iwssfv3kiikq366iav3wxvd5kavrb-zotero-mcp-0.1.4/bin/zotero-mcp version
Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors
onnxruntime cpuid_info warning: Failed to initialize PyTorch cpuinfo library. May cause CPU EP performance degradation due to undetected CPU features.
onnxruntime cpuid_info warning: Unknown CPU vendor. cpuinfo_vendor value: 0
terminate called after throwing an instance of &#x27;onnxruntime::OnnxRuntimeException&#x27;
  what():  /build/source/include/onnxruntime/core/common/logging/logging.h:371 static const onnxruntime::logging::Logger&amp; onnxruntime::logging::LoggingManager::DefaultLogger() Attempt to use DefaultLogger but none has been registered.</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- zotero-mcp
- zotero-mcp.dist

  :white_check_mark: 4 packages built:

- python313Packages.pyzotero
- python313Packages.pyzotero.dist
- python314Packages.pyzotero
- python314Packages.pyzotero.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- python313Packages.pyzotero
- python313Packages.pyzotero.dist
- python314Packages.pyzotero
- python314Packages.pyzotero.dist
- zotero-mcp
- zotero-mcp.dist
