From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-client: init at 26.7.0
Date: Mon, 20 Apr 2026 20:11:04 +0000
Message-ID: <506686.c4283955504@nixpkgs.nixlore.dev>
In-Reply-To: <506686@nixpkgs.nixlore.dev>
References: <506686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506686#issuecomment-4283955504
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506686`
Commit: `ed09a917b008271f734019e93afd16f3dc0708f2`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- actual-client
- actual-server

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- actual-client
- actual-server

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- actual-server

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- actual-server

---

Error logs: `x86_64-darwin`

actual-server
<pre>Keeping th.json.
tr.json has 130 keys (6.48%).
Deleted tr.json due to insufficient keys.
uk.json has 1822 keys (90.83%).
Keeping uk.json.
vi.json has 22 keys (1.10%).
Deleted vi.json due to insufficient keys.
zh-Hans.json has 1310 keys (65.30%).
Keeping zh-Hans.json.
zh-Hant.json has 122 keys (6.08%).
Deleted zh-Hant.json due to insufficient keys.
Processing completed.
error during build:
Error: getaddrinfo ENOTFOUND localhost
    at GetAddrInfoReqWrap.onlookup [as oncomplete] (node:internal/dns/promises:88:17) {
  errno: -3008,
  code: &#x27;ENOTFOUND&#x27;,
  syscall: &#x27;getaddrinfo&#x27;,
  hostname: &#x27;localhost&#x27;
}</pre>

---

Error logs: `aarch64-darwin`

actual-server
<pre>Keeping th.json.
tr.json has 130 keys (6.48%).
Deleted tr.json due to insufficient keys.
uk.json has 1822 keys (90.83%).
Keeping uk.json.
vi.json has 22 keys (1.10%).
Deleted vi.json due to insufficient keys.
zh-Hans.json has 1310 keys (65.30%).
Keeping zh-Hans.json.
zh-Hant.json has 122 keys (6.08%).
Deleted zh-Hant.json due to insufficient keys.
Processing completed.
error during build:
Error: getaddrinfo ENOTFOUND localhost
    at GetAddrInfoReqWrap.onlookup [as oncomplete] (node:internal/dns/promises:88:17) {
  errno: -3008,
  code: &#x27;ENOTFOUND&#x27;,
  syscall: &#x27;getaddrinfo&#x27;,
  hostname: &#x27;localhost&#x27;
}</pre>
