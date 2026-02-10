From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] talm: init at 0.22.1
Date: Tue, 10 Feb 2026 05:09:22 +0000
Message-ID: <488273.c3875375935@nixpkgs.nixlore.dev>
In-Reply-To: <488273@nixpkgs.nixlore.dev>
References: <488273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488273#issuecomment-3875375935
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488273`
Commit: [`e2d32de7f8b5f00e8f57b0b8abf741769a547632`](https://github.com/NixOS/nixpkgs/commit/e2d32de7f8b5f00e8f57b0b8abf741769a547632) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e2d32de7f8b5f00e8f57b0b8abf741769a547632..pull/488273/head))
Merge: [`858a45150d888916739f8b0df38dd313d4a94448`](https://github.com/NixOS/nixpkgs/commit/858a45150d888916739f8b0df38dd313d4a94448)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/21817477331

---
### `x86_64-linux`

  :x: 1 package failed to build:

- talm

---

Error logs: `x86_64-linux`

talm
<pre>Building subPackage ./charts
Building subPackage ./pkg/age
Building subPackage ./pkg/commands
Building subPackage ./pkg/engine
Building subPackage ./pkg/engine/helm
Building subPackage ./pkg/generated
Building subPackage ./pkg/modeline
Building subPackage ./pkg/yamltools
buildPhase completed in 2 minutes 36 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/cozystack/talm/pkg/engine	0.020s
--- FAIL: TestRenderWithDNS (0.00s)
    engine_test.go:232: Failed to render templates: template: moby/templates/test1:1:2: executing &quot;moby/templates/test1&quot; at &lt;getHostByName &quot;helm.sh&quot;&gt;: error calling getHostByName: invalid argument to Intn
    engine_test.go:238: Expected IP address, got &quot;&quot;
2026/02/09 08:48:49 [INFO] Fail: This is an error
2026/02/09 08:48:49 [INFO] Missing required value: A valid &#x27;bases&#x27; is required
FAIL
FAIL	github.com/cozystack/talm/pkg/engine/helm	0.325s
FAIL</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- talm

---

Error logs: `aarch64-linux`

talm
<pre>Building subPackage ./charts
Building subPackage ./pkg/age
Building subPackage ./pkg/commands
Building subPackage ./pkg/engine
Building subPackage ./pkg/engine/helm
Building subPackage ./pkg/generated
Building subPackage ./pkg/modeline
Building subPackage ./pkg/yamltools
buildPhase completed in 1 minutes 34 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/cozystack/talm/pkg/engine	0.017s
--- FAIL: TestRenderWithDNS (0.00s)
    engine_test.go:232: Failed to render templates: template: moby/templates/test1:1:2: executing &quot;moby/templates/test1&quot; at &lt;getHostByName &quot;helm.sh&quot;&gt;: error calling getHostByName: invalid argument to Intn
    engine_test.go:238: Expected IP address, got &quot;&quot;
2026/02/09 08:44:29 [INFO] Fail: This is an error
2026/02/09 08:44:29 [INFO] Missing required value: A valid &#x27;bases&#x27; is required
FAIL
FAIL	github.com/cozystack/talm/pkg/engine/helm	0.254s
FAIL</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- talm

---

Error logs: `x86_64-darwin`

talm
<pre>Building subPackage ./charts
Building subPackage ./pkg/age
Building subPackage ./pkg/commands
Building subPackage ./pkg/engine
Building subPackage ./pkg/engine/helm
Building subPackage ./pkg/generated
Building subPackage ./pkg/modeline
Building subPackage ./pkg/yamltools
buildPhase completed in 14 minutes 10 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/cozystack/talm/pkg/engine	2.297s
--- FAIL: TestRenderWithDNS (0.01s)
    engine_test.go:232: Failed to render templates: template: moby/templates/test1:1:2: executing &quot;moby/templates/test1&quot; at &lt;getHostByName &quot;helm.sh&quot;&gt;: error calling getHostByName: invalid argument to Intn
    engine_test.go:238: Expected IP address, got &quot;&quot;
2026/02/10 05:08:40 [INFO] Fail: This is an error
2026/02/10 05:08:40 [INFO] Missing required value: A valid &#x27;bases&#x27; is required
FAIL
FAIL	github.com/cozystack/talm/pkg/engine/helm	2.223s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- talm

---

Error logs: `aarch64-darwin`

talm
<pre>Building subPackage ./charts
Building subPackage ./pkg/age
Building subPackage ./pkg/commands
Building subPackage ./pkg/engine
Building subPackage ./pkg/engine/helm
Building subPackage ./pkg/generated
Building subPackage ./pkg/modeline
Building subPackage ./pkg/yamltools
buildPhase completed in 3 minutes 12 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/cozystack/talm/pkg/engine	0.060s
--- FAIL: TestRenderWithDNS (0.00s)
    engine_test.go:232: Failed to render templates: template: moby/templates/test1:1:2: executing &quot;moby/templates/test1&quot; at &lt;getHostByName &quot;helm.sh&quot;&gt;: error calling getHostByName: invalid argument to Intn
    engine_test.go:238: Expected IP address, got &quot;&quot;
2026/02/10 04:45:14 [INFO] Fail: This is an error
2026/02/10 04:45:14 [INFO] Missing required value: A valid &#x27;bases&#x27; is required
FAIL
FAIL	github.com/cozystack/talm/pkg/engine/helm	0.320s
FAIL</pre>
