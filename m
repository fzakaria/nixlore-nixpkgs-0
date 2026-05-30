From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] databricks-cli: 0.290.2 -> 1.0.0
Date: Sat, 30 May 2026 01:34:52 +0000
Message-ID: <523613.c4581165281@nixpkgs.nixlore.dev>
In-Reply-To: <523613@nixpkgs.nixlore.dev>
References: <523613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523613#issuecomment-4581165281
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523613`
Commit: [`b731d3c84557d95a797c066bb7d70c987e7d627f`](https://github.com/NixOS/nixpkgs/commit/b731d3c84557d95a797c066bb7d70c987e7d627f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b731d3c84557d95a797c066bb7d70c987e7d627f..pull/523613/head))
Merge: [`ee9411d34583b7f08eac3b45569500ea207336e6`](https://github.com/NixOS/nixpkgs/commit/ee9411d34583b7f08eac3b45569500ea207336e6)

Logs: https://github.com/taranarmo/nixpkgs-review-gha/actions/runs/26670480838

---
### `x86_64-linux`

  :x: 1 package failed to build:

- databricks-cli

---

databricks-cli
<pre>github.com/databricks/cli/bundle.(*Bundle).WorkspaceClientE.(*Bundle).initClientOnce.func1()
	/build/source/bundle/bundle.go:226 +0x27
github.com/databricks/cli/bundle.(*Bundle).WorkspaceClientE.(*Bundle).initClientOnce.OnceValues[...].func2.1()
	/nix/store/33fw5m31lfcnk4ff2f0df7j2bxnh8lgk-go-1.26.3/share/go/src/sync/oncefunc.go:101 +0x58
sync.(*Once).doSlow(0x48d085?, 0x18?)
	/nix/store/33fw5m31lfcnk4ff2f0df7j2bxnh8lgk-go-1.26.3/share/go/src/sync/once.go:78 +0xac
sync.(*Once).Do(0x3a1a19063808?, 0x3a1a18dd7660?)
	/nix/store/33fw5m31lfcnk4ff2f0df7j2bxnh8lgk-go-1.26.3/share/go/src/sync/once.go:69 +0x19
github.com/databricks/cli/bundle.(*Bundle).WorkspaceClientE.(*Bundle).initClientOnce.OnceValues[...].func2()
	/nix/store/33fw5m31lfcnk4ff2f0df7j2bxnh8lgk-go-1.26.3/share/go/src/sync/oncefunc.go:93 +0x45
github.com/databricks/cli/bundle.(*Bundle).WorkspaceClientE(0x3a1a19063808?, {0x14ebad0?, 0x3a1a190972c0?})
	/build/source/bundle/bundle.go:238 +0x14f
github.com/databricks/cli/bundle.TestClearWorkspaceClient(0x3a1a190b3208)
	/build/source/bundle/bundle_test.go:189 +0x9a
testing.tRunner(0x3a1a190b3208, 0x14cf880)
	/nix/store/33fw5m31lfcnk4ff2f0df7j2bxnh8lgk-go-1.26.3/share/go/src/testing/testing.go:2036 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/33fw5m31lfcnk4ff2f0df7j2bxnh8lgk-go-1.26.3/share/go/src/testing/testing.go:2101 +0x4c5
FAIL	github.com/databricks/cli/bundle	600.011s
FAIL</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- databricks-cli

---

databricks-cli
<pre>github.com/databricks/cli/bundle.(*Bundle).WorkspaceClientE.(*Bundle).initClientOnce.func1()
	/build/source/bundle/bundle.go:226 +0x2c
github.com/databricks/cli/bundle.(*Bundle).WorkspaceClientE.(*Bundle).initClientOnce.OnceValues[...].func2.1()
	/nix/store/jkcwcbwvhgzmxg59798z4clmj4bfv42i-go-1.26.3/share/go/src/sync/oncefunc.go:101 +0x54
sync.(*Once).doSlow(0x18?, 0xd374a0?)
	/nix/store/jkcwcbwvhgzmxg59798z4clmj4bfv42i-go-1.26.3/share/go/src/sync/once.go:78 +0xdc
sync.(*Once).Do(0x395b17341e48?, 0x9ce86c?)
	/nix/store/jkcwcbwvhgzmxg59798z4clmj4bfv42i-go-1.26.3/share/go/src/sync/once.go:69 +0x24
github.com/databricks/cli/bundle.(*Bundle).WorkspaceClientE.(*Bundle).initClientOnce.OnceValues[...].func2()
	/nix/store/jkcwcbwvhgzmxg59798z4clmj4bfv42i-go-1.26.3/share/go/src/sync/oncefunc.go:93 +0x3c
github.com/databricks/cli/bundle.(*Bundle).WorkspaceClientE(0x395b175c3808?, {0xf5b2f0?, 0x395b175f72c0?})
	/build/source/bundle/bundle.go:238 +0x138
github.com/databricks/cli/bundle.TestClearWorkspaceClient(0x395b17613208)
	/build/source/bundle/bundle_test.go:189 +0x74
testing.tRunner(0x395b17613208, 0xf3f120)
	/nix/store/jkcwcbwvhgzmxg59798z4clmj4bfv42i-go-1.26.3/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/jkcwcbwvhgzmxg59798z4clmj4bfv42i-go-1.26.3/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/databricks/cli/bundle	600.010s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- databricks-cli

---

databricks-cli
<pre>hint: 	git branch -m &lt;name&gt;
hint:
hint: Disable this message with &quot;git config set advice.defaultBranchName false&quot;
Initialized empty Git repository in /nix/build/nix-41583-1094278073/source/.git/
ok  	github.com/databricks/cli	0.391s
2026/05/30 01:26:56 WARN Failed to resolve host metadata: fetching host metadata from &quot;https://nonexistent.example.com/.well-known/databricks-config&quot;: Get &quot;https://nonexistent.example.com/.well-known/databricks-config&quot;: dial tcp: lookup nonexistent.example.com: no such host. Falling back to user config. sdk=true
2026/05/30 01:26:56 WARN Failed to resolve host metadata: fetching host metadata from &quot;https://nonexistent.example.com/.well-known/databricks-config&quot;: Get &quot;https://nonexistent.example.com/.well-known/databricks-config&quot;: dial tcp: lookup nonexistent.example.com: no such host. Falling back to user config. sdk=true
--- FAIL: TestClearWorkspaceClient (0.03s)
    bundle_test.go:191:
        	Error Trace:	/nix/build/nix-41583-1094278073/source/bundle/bundle_test.go:191
        	Error:      	&quot;cannot resolve bundle auth configuration: cannot parse config file: open /homeless-shelter/.databrickscfg: no such file or directory&quot; does not contain &quot;profile-A&quot;
        	Test:       	TestClearWorkspaceClient
    bundle_test.go:204:
        	Error Trace:	/nix/build/nix-41583-1094278073/source/bundle/bundle_test.go:204
        	Error:      	&quot;cannot resolve bundle auth configuration: cannot parse config file: open /homeless-shelter/.databrickscfg: no such file or directory&quot; does not contain &quot;profile-B&quot;
        	Test:       	TestClearWorkspaceClient
        	Messages:   	expected re-execution to pick up new profile
FAIL
FAIL	github.com/databricks/cli/bundle	0.061s
FAIL</pre>
