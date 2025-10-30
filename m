From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glang: init at 0.2.0
Date: Thu, 30 Oct 2025 19:58:14 +0000
Message-ID: <453737.c3469850161@nixpkgs.nixlore.dev>
In-Reply-To: <453737@nixpkgs.nixlore.dev>
References: <453737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453737#issuecomment-3469850161
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453737`
Commit: [`1904c9fbc707012d5af3415e39005756f1fc9ad7`](https://github.com/NixOS/nixpkgs/commit/1904c9fbc707012d5af3415e39005756f1fc9ad7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1904c9fbc707012d5af3415e39005756f1fc9ad7..pull/453737/head))
Merge: [`9291ee480be6c5d043845ad293e940ca8ec3b11d`](https://github.com/NixOS/nixpkgs/commit/9291ee480be6c5d043845ad293e940ca8ec3b11d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18953262681

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- glang

---

Error logs: `aarch64-darwin`

glang
<pre>Finished cargoBuildHook
buildPhase completed in 1 minutes 42 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-17210-949225780/ in /nix/store/2km051scqn52agdkfzdvfx1vrgrsc4p7-glang-0.1.2...
patching script interpreter paths in /nix/store/2km051scqn52agdkfzdvfx1vrgrsc4p7-glang-0.1.2
stripping (with command strip and flags -S) in  /nix/store/2km051scqn52agdkfzdvfx1vrgrsc4p7-glang-0.1.2/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.1.2 in the output of the command /nix/store/2km051scqn52agdkfzdvfx1vrgrsc4p7-glang-0.1.2/bin/glang --help
Error occured in crates/glang-package-manager/src/manager.rs:33:42
Unable to build &#x27;.glang&#x27; configuration directory: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }
Did not find version 0.1.2 in the output of the command /nix/store/2km051scqn52agdkfzdvfx1vrgrsc4p7-glang-0.1.2/bin/glang --version
Error occured in crates/glang-package-manager/src/manager.rs:33:42
Unable to build &#x27;.glang&#x27; configuration directory: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }</pre>
