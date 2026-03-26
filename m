From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarr: add packaging info and fix install dir
Date: Thu, 26 Mar 2026 18:32:08 +0000
Message-ID: <484258.c4137300258@nixpkgs.nixlore.dev>
In-Reply-To: <484258@nixpkgs.nixlore.dev>
References: <484258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484258#issuecomment-4137300258
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484258`
Commit: `fb4eccca212b6bbe24110b1e0d626077a383a61d`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- sonarr

---

Error logs: `aarch64-darwin`

sonarr
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/62qvv1kcnzk6953gh8x59m9jaxpxshbl-source-patched
source root is source-patched
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configureNuget
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configureNuget&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Executing dotnetConfigureHook
=========/nix/store/47cczyi2k96smhabh0pslly456hwq6bf-dotnet-hook/nix-support/setup-hook: line 31: 30608 Abort trap: 6              dotnet restore ${1+&quot;$projectFile&quot;} -p:ContinuousIntegrationBuild=true -p:Deterministic=true -p:NuGetAudit=false --runtime &quot;$runtimeId&quot; &quot;${flags[@]}&quot;</pre>
