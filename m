From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: modernize, bump
Date: Sat, 18 Oct 2025 20:35:51 +0000
Message-ID: <453117.c3418799161@nixpkgs.nixlore.dev>
In-Reply-To: <453117@nixpkgs.nixlore.dev>
References: <453117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453117#issuecomment-3418799161
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453117`
Commit: [`f99a02696aa5be6ca62a18ede82a5620015cedc2`](https://github.com/NixOS/nixpkgs/commit/f99a02696aa5be6ca62a18ede82a5620015cedc2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f99a02696aa5be6ca62a18ede82a5620015cedc2..pull/453117/head))
Merge: [`1591a2404dd9271a4d653053d28e38ed4c1439fd`](https://github.com/NixOS/nixpkgs/commit/1591a2404dd9271a4d653053d28e38ed4c1439fd)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18619621318

---
### `x86_64-linux`

  :x: 1 package failed to build:

- swiftformat

---

Error logs: `x86_64-linux`

swiftformat
<pre>unpacking source archive /nix/store/k83vajk9cb6xaia2fkxdbkr6bwr0wyz4-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j 4 -c release
warning: /homeless-shelter/.cache/org.swift.swiftpm is not accessible or not writable, disabling user-level cache features.
warning: &#x27;source&#x27;: failed loading cached manifest for &#x27;source&#x27;: Error Domain=NSCocoaErrorDomain Code=4 &quot;The file doesn’t exist.&quot;
warning: &#x27;source&#x27;: failed closing manifest db cache: Error Domain=NSCocoaErrorDomain Code=4 &quot;The file doesn’t exist.&quot;
error: &#x27;source&#x27;: Invalid manifest (compiled with: [&quot;/nix/store/rr28y88qnl1c8zx0hrh7f6s6mly1cw8f-swift-wrapper-5.10.1/bin/swiftc&quot;, &quot;-vfsoverlay&quot;, &quot;/build/TemporaryDirectory.4vXGky/vfs.yaml&quot;, &quot;-L&quot;, &quot;/nix/store/8qhrp94z2qkrpqwz71ag6i7vr3qzbi65-swiftpm-5.10.1/lib/swift/pm/ManifestAPI&quot;, &quot;-lPackageDescription&quot;, &quot;-Xlinker&quot;, &quot;-rpath&quot;, &quot;-Xlinker&quot;, &quot;/nix/store/8qhrp94z2qkrpqwz71ag6i7vr3qzbi65-swiftpm-5.10.1/lib/swift/pm/ManifestAPI&quot;, &quot;-swift-version&quot;, &quot;5&quot;, &quot;-I&quot;, &quot;/nix/store/8qhrp94z2qkrpqwz71ag6i7vr3qzbi65-swiftpm-5.10.1/lib/swift/pm/ManifestAPI&quot;, &quot;-package-description-version&quot;, &quot;5.7.0&quot;, &quot;/build/source/Package.swift&quot;, &quot;-Xfrontend&quot;, &quot;-disable-implicit-concurrency-module-import&quot;, &quot;-Xfrontend&quot;, &quot;-disable-implicit-string-processing-module-import&quot;, &quot;-o&quot;, &quot;/build/TemporaryDirectory.uzMaL5/source-manifest&quot;])
error: fatalError
/build/source/Package.swift:1:8: error: no such module &#x27;Foundation&#x27;
import Foundation
       ^</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- swiftformat

---

Error logs: `aarch64-linux`

swiftformat
<pre>unpacking source archive /nix/store/k83vajk9cb6xaia2fkxdbkr6bwr0wyz4-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j 4 -c release
warning: /homeless-shelter/.cache/org.swift.swiftpm is not accessible or not writable, disabling user-level cache features.
warning: &#x27;source&#x27;: failed loading cached manifest for &#x27;source&#x27;: Error Domain=NSCocoaErrorDomain Code=4 &quot;The file doesn’t exist.&quot;
warning: &#x27;source&#x27;: failed closing manifest db cache: Error Domain=NSCocoaErrorDomain Code=4 &quot;The file doesn’t exist.&quot;
error: &#x27;source&#x27;: Invalid manifest (compiled with: [&quot;/nix/store/7k441jddy8zxa9ilmi935s6grck2fynq-swift-wrapper-5.10.1/bin/swiftc&quot;, &quot;-vfsoverlay&quot;, &quot;/build/TemporaryDirectory.7i2wFv/vfs.yaml&quot;, &quot;-L&quot;, &quot;/nix/store/di8yjb4i9g2r0m5r08wah8yjxg1k2rz6-swiftpm-5.10.1/lib/swift/pm/ManifestAPI&quot;, &quot;-lPackageDescription&quot;, &quot;-Xlinker&quot;, &quot;-rpath&quot;, &quot;-Xlinker&quot;, &quot;/nix/store/di8yjb4i9g2r0m5r08wah8yjxg1k2rz6-swiftpm-5.10.1/lib/swift/pm/ManifestAPI&quot;, &quot;-swift-version&quot;, &quot;5&quot;, &quot;-I&quot;, &quot;/nix/store/di8yjb4i9g2r0m5r08wah8yjxg1k2rz6-swiftpm-5.10.1/lib/swift/pm/ManifestAPI&quot;, &quot;-package-description-version&quot;, &quot;5.7.0&quot;, &quot;/build/source/Package.swift&quot;, &quot;-Xfrontend&quot;, &quot;-disable-implicit-concurrency-module-import&quot;, &quot;-Xfrontend&quot;, &quot;-disable-implicit-string-processing-module-import&quot;, &quot;-o&quot;, &quot;/build/TemporaryDirectory.xtdhKi/source-manifest&quot;])
error: fatalError
/build/source/Package.swift:1:8: error: no such module &#x27;Foundation&#x27;
import Foundation
       ^</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- swiftformat

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- swiftformat
