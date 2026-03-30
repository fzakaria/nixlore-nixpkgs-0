From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oathkeeper: run upstream test suite
Date: Mon, 30 Mar 2026 23:42:28 +0000
Message-ID: <502030.c4158834760@nixpkgs.nixlore.dev>
In-Reply-To: <502030@nixpkgs.nixlore.dev>
References: <502030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502030#issuecomment-4158834760
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502030`
Commit: [`e0903ce5b12b8f6a3644c25b037693cc2cb87e0d`](https://github.com/NixOS/nixpkgs/commit/e0903ce5b12b8f6a3644c25b037693cc2cb87e0d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e0903ce5b12b8f6a3644c25b037693cc2cb87e0d..pull/502030/head))
Merge: [`ca01056b5e39a331b73206e2af5fb900e43def3b`](https://github.com/NixOS/nixpkgs/commit/ca01056b5e39a331b73206e2af5fb900e43def3b)

Logs: https://github.com/debtquity/nixpkgs-review-gha/actions/runs/23772807808

---
### `x86_64-linux`

  :x: 1 package failed to build:

- oathkeeper

---

Error logs: `x86_64-linux`

oathkeeper
<pre>  Response Code: 500
  Further Info: [An error occurred while handling a request]
ERROR: Access credentials are not sufficient to access this resource
  Request: &amp;{POST /oauth2/token HTTP/1.1 1 1 map[Accept-Encoding:[gzip] Authorization:[Basic Y2xpZW50OnNlY3JldA==] Content-Length:[29] Content-Type:[application/x-www-form-urlencoded] User-Agent:[Go-http-client/1.1]] 0x782f6cb4640 &lt;nil&gt; 29 [] false 127.0.0.1:39223 map[] map[] &lt;nil&gt; map[] 127.0.0.1:53618 /oauth2/token &lt;nil&gt; &lt;nil&gt; &lt;nil&gt;  0x782f6cac410 &lt;nil&gt; [] map[]}
  Response Code: 403
  Further Info: [An error occurred while handling a request]
FAIL
FAIL	github.com/ory/oathkeeper/pipeline/authn	7.538s
ok  	github.com/ory/oathkeeper/pipeline/authz	2.646s
ok  	github.com/ory/oathkeeper/pipeline/errors	0.201s
ok  	github.com/ory/oathkeeper/pipeline/mutate	0.896s
ok  	github.com/ory/oathkeeper/proxy	3.987s
ok  	github.com/ory/oathkeeper/rule	2.024s
?   	github.com/ory/oathkeeper/spec	[no test files]
?   	github.com/ory/oathkeeper/test/bearer-token/okapi	[no test files]
?   	github.com/ory/oathkeeper/test/e2e/okapi	[no test files]
?   	github.com/ory/oathkeeper/test/e2e/okclient	[no test files]
?   	github.com/ory/oathkeeper/x	[no test files]
?   	github.com/ory/oathkeeper/x/header	[no test files]
FAIL</pre>

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- oathkeeper

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- oathkeeper

---

Error logs: `x86_64-darwin`

oathkeeper
<pre>  Response Code: 500
  Further Info: [An error occurred while handling a request]
ERROR: Access credentials are not sufficient to access this resource
  Request: &amp;{POST /oauth2/token HTTP/1.1 1 1 map[Accept-Encoding:[gzip] Authorization:[Basic Y2xpZW50OnNlY3JldA==] Content-Length:[29] Content-Type:[application/x-www-form-urlencoded] User-Agent:[Go-http-client/1.1]] 0x3d8d502e0dc0 &lt;nil&gt; 29 [] false 127.0.0.1:49446 map[] map[] &lt;nil&gt; map[] 127.0.0.1:49447 /oauth2/token &lt;nil&gt; &lt;nil&gt; &lt;nil&gt;  0x3d8d500a58b0 &lt;nil&gt; [] map[]}
  Response Code: 403
  Further Info: [An error occurred while handling a request]
FAIL
FAIL	github.com/ory/oathkeeper/pipeline/authn	37.886s
ok  	github.com/ory/oathkeeper/pipeline/authz	5.511s
ok  	github.com/ory/oathkeeper/pipeline/errors	3.105s
ok  	github.com/ory/oathkeeper/pipeline/mutate	3.695s
ok  	github.com/ory/oathkeeper/proxy	6.417s
ok  	github.com/ory/oathkeeper/rule	5.053s
?   	github.com/ory/oathkeeper/spec	[no test files]
?   	github.com/ory/oathkeeper/test/bearer-token/okapi	[no test files]
?   	github.com/ory/oathkeeper/test/e2e/okapi	[no test files]
?   	github.com/ory/oathkeeper/test/e2e/okclient	[no test files]
?   	github.com/ory/oathkeeper/x	[no test files]
?   	github.com/ory/oathkeeper/x/header	[no test files]
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- oathkeeper

---

Error logs: `aarch64-darwin`

oathkeeper
<pre>  Response Code: 500
  Further Info: [An error occurred while handling a request]
ERROR: Access credentials are not sufficient to access this resource
  Request: &amp;{POST /oauth2/token HTTP/1.1 1 1 map[Accept-Encoding:[gzip] Authorization:[Basic Y2xpZW50OnNlY3JldA==] Content-Length:[29] Content-Type:[application/x-www-form-urlencoded] User-Agent:[Go-http-client/1.1]] 0x6e58790c0980 &lt;nil&gt; 29 [] false 127.0.0.1:49474 map[] map[] &lt;nil&gt; map[] 127.0.0.1:49475 /oauth2/token &lt;nil&gt; &lt;nil&gt; &lt;nil&gt;  0x6e587922a410 &lt;nil&gt; [] map[]}
  Response Code: 403
  Further Info: [An error occurred while handling a request]
FAIL
FAIL	github.com/ory/oathkeeper/pipeline/authn	8.715s
ok  	github.com/ory/oathkeeper/pipeline/authz	1.731s
ok  	github.com/ory/oathkeeper/pipeline/errors	0.086s
ok  	github.com/ory/oathkeeper/pipeline/mutate	0.768s
ok  	github.com/ory/oathkeeper/proxy	2.125s
ok  	github.com/ory/oathkeeper/rule	1.835s
?   	github.com/ory/oathkeeper/spec	[no test files]
?   	github.com/ory/oathkeeper/test/bearer-token/okapi	[no test files]
?   	github.com/ory/oathkeeper/test/e2e/okapi	[no test files]
?   	github.com/ory/oathkeeper/test/e2e/okclient	[no test files]
?   	github.com/ory/oathkeeper/x	[no test files]
?   	github.com/ory/oathkeeper/x/header	[no test files]
FAIL</pre>
