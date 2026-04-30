From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyberia: init at 0.2.8
Date: Thu, 30 Apr 2026 16:26:17 +0000
Message-ID: <515090.c4354236267@nixpkgs.nixlore.dev>
In-Reply-To: <515090@nixpkgs.nixlore.dev>
References: <515090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515090#issuecomment-4354236267
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515090`
Commit: [`779db3e7a6085c13310be733fef4fbeee0e19d27`](https://github.com/NixOS/nixpkgs/commit/779db3e7a6085c13310be733fef4fbeee0e19d27) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/779db3e7a6085c13310be733fef4fbeee0e19d27..pull/515090/head))
Merge: [`7c69c65ce676e87765210cf5278fb5fc235a5069`](https://github.com/NixOS/nixpkgs/commit/7c69c65ce676e87765210cf5278fb5fc235a5069)

Logs: https://github.com/ToasterUwU/nixpkgs-review-gha/actions/runs/25175801181

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cyberia

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cyberia

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- cyberia

---

Error logs: `x86_64-darwin`

cyberia
<pre>27 | |     })
28 | |     .await
   | |__________^ cannot infer type

error[E0282]: type annotations needed
  --&gt; src/security/secrets.rs:34:5
   |
34 | /     tokio::task::spawn_blocking(move || {
35 | |         let entry = keyring::Entry::new(SERVICE, &amp;key)
36 | |             .map_err(|e| AppError::Storage(format!(&quot;Keyring entry error: {}&quot;, e)))?;
37 | |         entry
...  |
40 | |     })
41 | |     .await
   | |__________^ cannot infer type

Some errors have detailed explanations: E0282, E0433.
For more information about an error, try `rustc --explain E0282`.
error: could not compile `cyberia` (lib) due to 6 previous errors
       Error failed to build app: failed to build app</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- cyberia

---

Error logs: `aarch64-darwin`

cyberia
<pre>27 | |     })
28 | |     .await
   | |__________^ cannot infer type

error[E0282]: type annotations needed
  --&gt; src/security/secrets.rs:34:5
   |
34 | /     tokio::task::spawn_blocking(move || {
35 | |         let entry = keyring::Entry::new(SERVICE, &amp;key)
36 | |             .map_err(|e| AppError::Storage(format!(&quot;Keyring entry error: {}&quot;, e)))?;
37 | |         entry
...  |
40 | |     })
41 | |     .await
   | |__________^ cannot infer type

Some errors have detailed explanations: E0282, E0433.
For more information about an error, try `rustc --explain E0282`.
error: could not compile `cyberia` (lib) due to 6 previous errors
       Error failed to build app: failed to build app</pre>
