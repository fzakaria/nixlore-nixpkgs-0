From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stoolap: init at 0.3.7
Date: Wed, 18 Mar 2026 10:00:24 +0000
Message-ID: <500725.c4081215235@nixpkgs.nixlore.dev>
In-Reply-To: <500725@nixpkgs.nixlore.dev>
References: <500725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500725#issuecomment-4081215235
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500725`
Commit: [`1c499e1dd0f5902c07025307aa6a01201d9fbe60`](https://github.com/NixOS/nixpkgs/commit/1c499e1dd0f5902c07025307aa6a01201d9fbe60) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c499e1dd0f5902c07025307aa6a01201d9fbe60..pull/500725/head))
Merge: [`b16684214a5954b425f82c253d57b6da91f47370`](https://github.com/NixOS/nixpkgs/commit/b16684214a5954b425f82c253d57b6da91f47370)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/23238729192

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- stoolap

---

Error logs: `aarch64-darwin`

stoolap
<pre>   Compiling page_size v0.6.0
   Compiling async-trait v0.1.89
   Compiling radsort v0.1.1
   Compiling mintex v0.1.4
   Compiling bytes v1.11.1
   Compiling anes v0.1.6
   Compiling similar v2.7.0
   Compiling thousands v0.2.0
   Compiling humantime v2.3.0
   Compiling oorandom v11.1.5
   Compiling glob v0.3.3
   Compiling unarray v0.1.4
   Compiling proptest v1.10.0
   Compiling sqllogictest v0.29.1
   Compiling criterion v0.8.2
   Compiling dhat v0.3.3
error: building tests with panic=abort is not supported without `-Zpanic_abort_tests`

error: could not compile `stoolap` (lib test) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>
