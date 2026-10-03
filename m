From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cline: 3.0.65 -> 3.0.68
Date: Sat, 03 Oct 2026 11:39:57 +0000
Message-ID: <569757.c5968803770@nixpkgs.nixlore.dev>
In-Reply-To: <569757@nixpkgs.nixlore.dev>
References: <569757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569757#issuecomment-5968803770
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569757`
Commit: `46401a9f07316bcb797c0bf014e7a1c529374c76`

---
### `x86_64-linux`

  ✅ 1 package built:

- cline

---
### `aarch64-linux`

  ✅ 1 package built:

- cline

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- cline

---

cline
<pre>171 |   return new Promise((resolvePort, reject) =&gt; {
172 |           const server = createServer();
173 |           server.once(&quot;error&quot;, reject);
174 |           server.listen(0, &quot;127.0.0.1&quot;, () =&gt; {
               ^
error: Failed to listen at 127.0.0.1
 syscall: &quot;listen&quot;,
   errno: 1,
 address: &quot;127.0.0.1&quot;,
    port: 0,
    code: &quot;EPERM&quot;

      at &lt;anonymous&gt; (node:net:2115:30)
      at listenInCluster (node:net:2192:24)
      at listen (node:net:2066:20)
      at &lt;anonymous&gt; (/nix/var/nix/builds/nix-33898-1150122716/source/apps/cli/script/build.ts:174:10)
      at new Promise (1:11)
      at findFreePort (/nix/var/nix/builds/nix-33898-1150122716/source/apps/cli/script/build.ts:171:9)
      at /nix/var/nix/builds/nix-33898-1150122716/source/apps/cli/script/build.ts:289:34
</pre>
