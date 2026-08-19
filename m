From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gatk: 4.6.2.0 -> 4.7.0.0
Date: Wed, 19 Aug 2026 19:51:49 +0000
Message-ID: <553800.r4976164369@nixpkgs.nixlore.dev>
In-Reply-To: <553800@nixpkgs.nixlore.dev>
References: <553800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553800#pullrequestreview-4976164369
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nixpkgs-reviews:

```
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/zw2lg9lppgywjzy1izavh2sh96ijx4n7-gatk-4.7.0.0
checking for references to /build/ in /nix/store/zw2lg9lppgywjzy1izavh2sh96ijx4n7-gatk-4.7.0.0...
patching script interpreter paths in /nix/store/zw2lg9lppgywjzy1izavh2sh96ijx4n7-gatk-4.7.0.0
/nix/store/zw2lg9lppgywjzy1izavh2sh96ijx4n7-gatk-4.7.0.0/bin/gatk: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python"
stripping (with command strip and flags -S -p) in /nix/store/zw2lg9lppgywjzy1izavh2sh96ijx4n7-gatk-4.7.0.0/bin
```

Reviewed-by: apraga <apraga@users.noreply.github.com>
