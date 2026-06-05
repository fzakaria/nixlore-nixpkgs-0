From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seaweedfs: 4.24 -> 4.31
Date: Fri, 05 Jun 2026 11:53:18 +0000
Message-ID: <528356.c4631311432@nixpkgs.nixlore.dev>
In-Reply-To: <528356@nixpkgs.nixlore.dev>
References: <528356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528356#issuecomment-4631311432
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this error now on `aarch64-darwin`:
```
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/k13ick19zvl0lhckk351bal0rhdjahz9-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./weed
# github.com/elastic/gosigar
vendor/github.com/elastic/gosigar/concrete_sigar.go:20:12: cpuUsage.Get undefined (type Cpu has no field or method Get)
vendor/github.com/elastic/gosigar/concrete_sigar.go:30:14: cpuUsage.Get undefined (type Cpu has no field or method Get)
vendor/github.com/elastic/gosigar/concrete_sigar.go:49:11: l.Get undefined (type LoadAverage has no field or method Get)
vendor/github.com/elastic/gosigar/concrete_sigar.go:55:11: m.Get undefined (type Mem has no field or method Get)
vendor/github.com/elastic/gosigar/concrete_sigar.go:61:11: s.Get undefined (type Swap has no field or method Get)
vendor/github.com/elastic/gosigar/concrete_sigar.go:67:11: p.Get undefined (type HugeTLBPages has no field or method Get)
vendor/github.com/elastic/gosigar/concrete_sigar.go:79:12: fd.Get undefined (type FDUsage has no field or method Get)
vendor/github.com/elastic/gosigar/sigar_darwin.go:13:12: undefined: sysctlbyname
```
Edit: Same error on `x86_64-darwin`. Not quite sure why this is, I'm not as familiar with go, so if you have anything else you want me to try let me know!
