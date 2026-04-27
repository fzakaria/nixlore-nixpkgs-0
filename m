From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stripe-cli: 1.37.2 -> 1.40.8
Date: Mon, 27 Apr 2026 16:51:36 +0000
Message-ID: <513723.c4328857915@nixpkgs.nixlore.dev>
In-Reply-To: <513723@nixpkgs.nixlore.dev>
References: <513723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513723#issuecomment-4328857915
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513723`
Commit: [`728add8fe1108701018c593455ec91dfcd0cfa50`](https://github.com/NixOS/nixpkgs/commit/728add8fe1108701018c593455ec91dfcd0cfa50) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/728add8fe1108701018c593455ec91dfcd0cfa50..pull/513723/head))
Merge: [`a2a7b20ae83d41a79ab1b2933cdab9a90961da23`](https://github.com/NixOS/nixpkgs/commit/a2a7b20ae83d41a79ab1b2933cdab9a90961da23)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/25007448347

---
### `x86_64-linux`

  :x: 1 package failed to build:

- stripe-cli

---

Error logs: `x86_64-linux`

stripe-cli
<pre>installing &#x27;appB&#x27; v1.2.1...
could not install plugin &#x27;appB&#x27;: installed plugin &#x27;appB&#x27; could not be verified, aborting installation
installing &#x27;appA&#x27; v0.0.1...

installing &#x27;appA&#x27; v2.0.1...

installing &#x27;appA&#x27; v2.0.1...

installing &#x27;appA&#x27; v0.0.0...
could not install plugin &#x27;appA&#x27;: could not locate a valid checksum for appA version 0.0.0
installing &#x27;appA&#x27; v2.0.1...

--- FAIL: TestRefreshPluginManifestSucceedsIfNoAPIKey (0.00s)
    utilities_test.go:226:
        	Error Trace:	/build/source/pkg/plugins/utilities_test.go:226
        	Error:      	Expected nil, but got: &amp;url.Error{Op:&quot;Get&quot;, URL:&quot;https://stripe.jfrog.io/artifactory/stripe-cli-plugins-local/plugins.toml&quot;, Err:(*net.OpError)(0x3aa0a8e7ba90)}
        	Test:       	TestRefreshPluginManifestSucceedsIfNoAPIKey
FAIL
FAIL	github.com/stripe/stripe-cli/pkg/plugins	0.036s
FAIL</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- stripe-cli

---

Error logs: `aarch64-linux`

stripe-cli
<pre>ok  	github.com/stripe/stripe-cli/pkg/git	0.004s
ok  	github.com/stripe/stripe-cli/pkg/login	0.014s
ok  	github.com/stripe/stripe-cli/pkg/login/acct	0.004s
ok  	github.com/stripe/stripe-cli/pkg/login/keys	0.021s
ok  	github.com/stripe/stripe-cli/pkg/logtailing	6.008s
ok  	github.com/stripe/stripe-cli/pkg/parsers	0.005s
[ECHO] test
--- FAIL: TestGetReleaseForVersion (0.00s)
    runtime_test.go:326:
        	Error Trace:	/build/source/pkg/plugins/runtime_test.go:326
        	Error:      	Expected value not to be nil.
        	Test:       	TestGetReleaseForVersion
--- FAIL: TestRefreshPluginManifestSucceedsIfNoAPIKey (0.00s)
    utilities_test.go:226:
        	Error Trace:	/build/source/pkg/plugins/utilities_test.go:226
        	Error:      	Expected nil, but got: &amp;url.Error{Op:&quot;Get&quot;, URL:&quot;https://stripe.jfrog.io/artifactory/stripe-cli-plugins-local/plugins.toml&quot;, Err:(*net.OpError)(0x3dac49c26f50)}
        	Test:       	TestRefreshPluginManifestSucceedsIfNoAPIKey
FAIL
FAIL	github.com/stripe/stripe-cli/pkg/plugins	0.022s
FAIL</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- stripe-cli

---

Error logs: `x86_64-darwin`

stripe-cli
<pre>installing &#x27;appB&#x27; v1.2.1...
could not install plugin &#x27;appB&#x27;: installed plugin &#x27;appB&#x27; could not be verified, aborting installation
installing &#x27;appA&#x27; v0.0.1...

installing &#x27;appA&#x27; v2.0.1...

installing &#x27;appA&#x27; v2.0.1...

installing &#x27;appA&#x27; v0.0.0...
could not install plugin &#x27;appA&#x27;: could not locate a valid checksum for appA version 0.0.0
installing &#x27;appA&#x27; v2.0.1...

--- FAIL: TestRefreshPluginManifestSucceedsIfNoAPIKey (0.08s)
    utilities_test.go:226:
        	Error Trace:	/nix/build/nix-4751-1381689288/source/pkg/plugins/utilities_test.go:226
        	Error:      	Expected nil, but got: &amp;url.Error{Op:&quot;Get&quot;, URL:&quot;https://stripe.jfrog.io/artifactory/stripe-cli-plugins-local/plugins.toml&quot;, Err:(*net.OpError)(0x353eeba21d10)}
        	Test:       	TestRefreshPluginManifestSucceedsIfNoAPIKey
FAIL
FAIL	github.com/stripe/stripe-cli/pkg/plugins	1.512s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- stripe-cli

---

Error logs: `aarch64-darwin`

stripe-cli
<pre>installing &#x27;appB&#x27; v1.2.1...
could not install plugin &#x27;appB&#x27;: installed plugin &#x27;appB&#x27; could not be verified, aborting installation
installing &#x27;appA&#x27; v0.0.1...

installing &#x27;appA&#x27; v2.0.1...

installing &#x27;appA&#x27; v2.0.1...

installing &#x27;appA&#x27; v0.0.0...
could not install plugin &#x27;appA&#x27;: could not locate a valid checksum for appA version 0.0.0
installing &#x27;appA&#x27; v2.0.1...

--- FAIL: TestRefreshPluginManifestSucceedsIfNoAPIKey (0.00s)
    utilities_test.go:226:
        	Error Trace:	/nix/build/nix-5847-840484224/source/pkg/plugins/utilities_test.go:226
        	Error:      	Expected nil, but got: &amp;url.Error{Op:&quot;Get&quot;, URL:&quot;https://stripe.jfrog.io/artifactory/stripe-cli-plugins-local/plugins.toml&quot;, Err:(*net.OpError)(0x5d7f19b94f0)}
        	Test:       	TestRefreshPluginManifestSucceedsIfNoAPIKey
FAIL
FAIL	github.com/stripe/stripe-cli/pkg/plugins	0.054s
FAIL</pre>
