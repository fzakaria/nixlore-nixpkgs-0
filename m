From: "pan93412" <pan93412@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubebuilder: 4.10.1 -> 4.13.0
Date: Thu, 05 Mar 2026 03:53:15 +0000
Message-ID: <496771.c4001947000@nixpkgs.nixlore.dev>
In-Reply-To: <496771@nixpkgs.nixlore.dev>
References: <496771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496771#issuecomment-4001947000
X-GitHub-Login: pan93412
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~@cmars, I am wondering if we can introduce the automatic upgradation (@r-ryantm) for this package?~~

---

It will be available when this PR gets merged:

```
Running nixpkgs-update (https://nix-community.org/update-bot/) with UPDATE_INFO: kubebuilder 4.10.1 -> 4.12.0 https://github.com/kubernetes-sigs/kubebuilder/releases
attrpath: kubebuilder
Checking auto update branch...
An auto update branch exists with message `kubebuilder: 4.10.1 -> 4.11.0`. New version is 4.12.0.
The auto update branch does not match or exceed the new version.
[version] 
[version] generic version rewriter does not support multiple hashes
[rustCrateVersion] 
[rustCrateVersion] No cargoHash found
[golangModuleVersion] 
[golangModuleVersion] Found old vendorHash = "sha256-NsD2yt73+uRitegezTWwBhF0iMCQ8XhDf6WM/j7kT0o="
[golangModuleVersion] Replaced vendorHash with sha256-RcEFvXJze3rkaBbPjwYaZiEDqS2Ox6gug7A2HyO3Y8g=
Received ExitFailure 1 when running
Raw command: nix-build --option sandbox true --arg config "{ allowUnfree = true; allowAliases = false; }" --arg overlays "[ ]" -A kubebuilder
nix build failed.
got build log for 'kubebuilder' from 'daemon'
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/f82dx9v401rg6zy0j9d1qqlfiz2xwqm2-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./cmd
stat /build/source/cmd: directory not found
```
