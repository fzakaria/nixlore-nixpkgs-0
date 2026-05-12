From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reproxy: 1.5.0 -> 1.6.0
Date: Tue, 12 May 2026 14:24:40 +0000
Message-ID: <519306.c4431492310@nixpkgs.nixlore.dev>
In-Reply-To: <519306@nixpkgs.nixlore.dev>
References: <519306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519306#issuecomment-4431492310
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519306`
Commit: [`e222ae734e1540d481aec129397f47d0f7dea7c9`](https://github.com/NixOS/nixpkgs/commit/e222ae734e1540d481aec129397f47d0f7dea7c9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e222ae734e1540d481aec129397f47d0f7dea7c9..pull/519306/head))
Merge: [`d66a74d2c77393cbbe018548cedabf46841457de`](https://github.com/NixOS/nixpkgs/commit/d66a74d2c77393cbbe018548cedabf46841457de)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/25739900727

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- reproxy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- reproxy

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- reproxy

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- reproxy

---

Error logs: `aarch64-darwin`

reproxy
<pre>2026/05/12 14:14:31 INFO  auth rejected for user &quot;test&quot; on /secure/test
2026/05/12 14:14:31 INFO  proxy  : * ^/global/(.*) -&gt; http://127.0.0.1:49645/global/$1
2026/05/12 14:14:31 INFO  proxy  : * ^/secure/(.*) -&gt; http://127.0.0.1:49645/secure/$1
2026/05/12 14:14:31 [WARN] can&#x27;t register prometheus totalRequests, duplicate metrics collector registration attempted
2026/05/12 14:14:31 [WARN] can&#x27;t register prometheus responseStatus, duplicate metrics collector registration attempted
2026/05/12 14:14:31 [WARN] can&#x27;t register prometheus httpDuration, duplicate metrics collector registration attempted
2026/05/12 14:14:31 INFO  activate http proxy server on 127.0.0.1:49644
2026/05/12 14:14:31 INFO  auth rejected for user &quot;globaluser&quot; on /secure/test
2026/05/12 14:14:31 INFO  auth rejected for user &quot;routeuser&quot; on /global/test
2026/05/12 14:14:31 [DEBUG] autocert manager for domains: [example.com localhost], location: /nix/build/nix-3659-1468401456/acme3662655884, email: &quot;&quot;, dns provider: &lt;nil&gt;
2026/05/12 14:14:31 [DEBUG] create http-challenge-only routes (no redirect)
2026/05/12 14:14:31 [DEBUG] acme dir: /nix/build/nix-3659-1468401456/acme1139466396
2026/05/12 14:14:31 [DEBUG] autocert manager for domains: [example.com localhost], location: /nix/build/nix-3659-1468401456/acme1139466396, email: &quot;&quot;, dns provider: &lt;nil&gt;
2026/05/12 14:14:31 [DEBUG] create http-challenge routes
2026/05/12 14:14:31 [DEBUG] acme dir: /nix/build/nix-3659-1468401456/acme1216003232
2026/05/12 14:14:31 [DEBUG] autocert manager for domains: [example.com localhost], location: /nix/build/nix-3659-1468401456/acme1216003232, email: &quot;&quot;, dns provider: *proxy.dnsProviderMock
2026/05/12 14:14:33 [DEBUG] autocert manager for domains: [initial.example.com], location: /nix/build/nix-3659-1468401456/acme2918179084, email: &quot;&quot;, dns provider: &lt;nil&gt;
FAIL
FAIL	github.com/umputun/reproxy/app/proxy	6.034s
FAIL</pre>
