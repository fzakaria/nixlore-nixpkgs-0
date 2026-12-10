From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grist-core: 1.7.22 -> 1.7.23
Date: Thu, 10 Dec 2026 13:31:08 +0000
Message-ID: <599321.c7587666268@nixpkgs.nixlore.dev>
In-Reply-To: <599321@nixpkgs.nixlore.dev>
References: <599321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599321#issuecomment-7587666268
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599321 --tests`
Commit: `199034b400a3095000fccb252568cd9a56fad8b5`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- grist-core.tests.grist-core

  ✅ 1 package built:

- grist-core

---

grist-core.tests.grist-core
<pre>machine # [   17.398119] node[775]:     raise Exception(&#x27;gvisor runsc problem: &#x27; + json.dumps(command))
machine # [   17.399663] node[775]: Exception: gvisor runsc problem: [&quot;runsc&quot;, &quot;-root&quot;, &quot;/tmp/runsc&quot;, &quot;-rootless&quot;, &quot;-network&quot;, &quot;none&quot;, &quot;run&quot;, &quot;_tmp_tmp7lfg9z8m&quot;]
machine # [   17.403118] node[775]:     at NSandbox._sandboxClosedError (/nix/store/hq7s29qnim4wd7qhv3yakpwbswv54jz5-grist-core-1.7.23/grist-core/_build/app/server/lib/NSandbox.js:386:16)
machine # [   17.405815] node[775]:     at NSandbox._sendData (/nix/store/hq7s29qnim4wd7qhv3yakpwbswv54jz5-grist-core-1.7.23/grist-core/_build/app/server/lib/NSandbox.js:334:24)
machine # [   17.408324] node[775]:     at NSandbox.pyCall (/nix/store/hq7s29qnim4wd7qhv3yakpwbswv54jz5-grist-core-1.7.23/grist-core/_build/app/server/lib/NSandbox.js:173:14)
machine # [   17.410821] node[775]:     at ActiveDoc._rawPyCall (/nix/store/hq7s29qnim4wd7qhv3yakpwbswv54jz5-grist-core-1.7.23/grist-core/_build/app/server/lib/ActiveDoc.js:3184:43)
machine # [   17.414116] node[775]:     at async ActiveDoc.applyActionsToDataEngine (/nix/store/hq7s29qnim4wd7qhv3yakpwbswv54jz5-grist-core-1.7.23/grist-core/_build/app/server/lib/ActiveDoc.js:1840:35)
machine # [   17.416967] node[775]:     at async Sharing._applyActionsToDataEngine (/nix/store/hq7s29qnim4wd7qhv3yakpwbswv54jz5-grist-core-1.7.23/grist-core/_build/app/server/lib/Sharing.js:198:29) access=owners, docId=new~7NFKranZfkY4eFsAJtaBBp
machine # [   17.420483] node[775]: 2026-12-10 13:31:01.618 - debug: ActiveDoc applyUserActions done startTs=1796909461299, start=2026-12-10T13:31:01.299Z, access=owners, docId=new~7NFKranZfkY4eFsAJtaBBp, mark_waitForInit=310, actionDesc=[[&#x27;AddEmptyTable&#x27;, null]], mark_accessRulesPreCheck=284, mark_end=319
machine # [   17.426062] node[775]: 2026-12-10 13:31:01.619 - warn: Error during api call to /docs: [Sandbox] PipeToSandbox is closed:   File &quot;/nix/store/hq7s29qnim4wd7qhv3yakpwbswv54jz5-grist-core-1.7.23/grist-core/sandbox/gvisor/run.py&quot;, line 253, in &lt;module&gt;
machine # [   17.429857] node[775]:     raise Exception(&#x27;gvisor runsc problem: &#x27; + json.dumps(command))
machine # [   17.431402] node[775]: Exception: gvisor runsc problem: [&quot;runsc&quot;, &quot;-root&quot;, &quot;/tmp/runsc&quot;, &quot;-rootless&quot;, &quot;-network&quot;, &quot;none&quot;, &quot;run&quot;, &quot;_tmp_tmp7lfg9z8m&quot;]
machine # [   17.433692] node[775]:  path=/docs, userId=1, altSessionId=qdfaU2odcSnRA5ppnhFaaU, body=undefined,
[19.50s] cleanup
[19.51s] kill QemuMachine (pid 48)
machine # [   17.440686] node[775]: 2026-12-10 13:31:01.657 - warn: Sandbox unexpectedly exited with code 1 signal null sandboxPid=853, flavor=gvisor, command=undefined, entryPoint=(default), docqemu-system-x86_64: terminating on signal 15 from pid 48 (/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python3.14)
machine # I[2026-12-10T13:31:01Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-12-10T13:31:01Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-12-10T13:31:01Z INFO  virtiofsd] Client disconnected, shutting down
[19.67s] (finished: cleanup, in 0.17 seconds)</pre>
