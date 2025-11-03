From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uppy-companion: migrate from nodePackages
Date: Mon, 03 Nov 2025 21:30:34 +0000
Message-ID: <457627.c3482681462@nixpkgs.nixlore.dev>
In-Reply-To: <457627@nixpkgs.nixlore.dev>
References: <457627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457627#issuecomment-3482681462
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails building on darwin:

## `nixpkgs-review` result for [#457627](https://github.com/NixOS/nixpkgs/pull/457627)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457627`
Commit: [`ce96967f53c223731e0c91d5f4d33bf3ddf03162`](https://github.com/NixOS/nixpkgs/commit/ce96967f53c223731e0c91d5f4d33bf3ddf03162) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ce96967f53c223731e0c91d5f4d33bf3ddf03162..pull/457627/head))
Merge: [`84b77845b14f89192b9d8c5fc6d991d8438d9f59`](https://github.com/NixOS/nixpkgs/commit/84b77845b14f89192b9d8c5fc6d991d8438d9f59)

Logs: https://github.com/jopejoe1/nixpkgs-review-gha/actions/runs/19049262800

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- uppy-companion

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- uppy-companion

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- uppy-companion

---

Error logs: `x86_64-darwin`

uppy-companion
<pre>➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0007---must_buildYN00078;;: │ lmdb@npm:3.2.6 must be built because it never has been before or the last one failed
➤ YN0000: └ Completed in 6s 455ms
➤ YN0000: · Done with warnings in 8s 351ms
finished yarnBerryConfigHook
configurePhase completed in 1 minutes 53 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }

⎯⎯⎯⎯⎯⎯⎯ Startup Error ⎯⎯⎯⎯⎯⎯⎯⎯
Error: getaddrinfo ENOTFOUND localhost
    at GetAddrInfoReqWrap.onlookup [as oncomplete] (node:internal/dns/promises:88:17) {
  errno: -3008,
  code: &#x27;ENOTFOUND&#x27;,
  syscall: &#x27;getaddrinfo&#x27;,
  hostname: &#x27;localhost&#x27;
}

</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- uppy-companion

---

Error logs: `aarch64-darwin`

uppy-companion
<pre>➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0007---must_buildYN00078;;: │ lmdb@npm:3.2.6 must be built because it never has been before or the last one failed
➤ YN0000: └ Completed in 2s 976ms
➤ YN0000: · Done with warnings in 5s 52ms
finished yarnBerryConfigHook
configurePhase completed in 1 minutes 28 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }

⎯⎯⎯⎯⎯⎯⎯ Startup Error ⎯⎯⎯⎯⎯⎯⎯⎯
Error: getaddrinfo ENOTFOUND localhost
    at GetAddrInfoReqWrap.onlookup [as oncomplete] (node:internal/dns/promises:88:17) {
  errno: -3008,
  code: &#x27;ENOTFOUND&#x27;,
  syscall: &#x27;getaddrinfo&#x27;,
  hostname: &#x27;localhost&#x27;
}

</pre>
