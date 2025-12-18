From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rocmPackages: 6.4.3 -> 7.0.2
Date: Thu, 18 Dec 2025 04:18:53 +0000
Message-ID: <469378.c3668290585@nixpkgs.nixlore.dev>
In-Reply-To: <469378@nixpkgs.nixlore.dev>
References: <469378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469378#issuecomment-3668290585
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my result of building amdsmi
```
error: builder for '/nix/store/rfgj6l572y7px9isw91l1k07yna9kdxp-amdsmi-7.0.1.drv' failed with exit code 1;
       last 15 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/p5xfhr0zmh6xy3203nlh7mavww64i5j9-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/1j2bp2i0q9wigk34f1fl76z3wqla8fqd-esmi-to-tag-4.2.patch
       > patching file CMakeLists.txt
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file CMakeLists.txt.rej
       > patching file src/amd_smi/amd_smi.cc
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file src/amd_smi/amd_smi.cc.rej
       For full logs, run:
         nix log /nix/store/rfgj6l572y7px9isw91l1k07yna9kdxp-amdsmi-7.0.1.drv
         ```
