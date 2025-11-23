From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] balena-cli: 22.4.13 -> 23.2.0
Date: Sun, 23 Nov 2025 11:08:18 +0000
Message-ID: <464188.c3567833374@nixpkgs.nixlore.dev>
In-Reply-To: <464188@nixpkgs.nixlore.dev>
References: <464188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464188#issuecomment-3567833374
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 464188`
Commit: `6ae1fbf4092fe9876c86beaac0ebc7f56d35073e`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- balena-cli

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- balena-cli

---

Error logs: `x86_64-darwin`

balena-cli
<pre>npm error gyp info spawn args &#x27;-Dnode_engine=v8&#x27;,
npm error gyp info spawn args &#x27;--depth=.&#x27;,
npm error gyp info spawn args &#x27;--no-parallel&#x27;,
npm error gyp info spawn args &#x27;--generator-output&#x27;,
npm error gyp info spawn args &#x27;build&#x27;,
npm error gyp info spawn args &#x27;-Goutput_dir=.&#x27;
npm error gyp info spawn args ]
npm error gyp: No Xcode or CLT version detected!
npm error gyp ERR! configure error
npm error gyp ERR! stack Error: `gyp` failed with exit code: 1
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/gs8kisl93z89i3znrls96v6ixnid5w7w-node-gyp-12.1.0/lib/node_modules/node-gyp/lib/configure.js:317:18)
npm error gyp ERR! stack at ChildProcess.emit (node:events:524:28)
npm error gyp ERR! stack at ChildProcess._handle.onexit (node:internal/child_process:293:12)
npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/9m7c3y51nqjxbmkrwcpxp2i3kzcg98nh-nodejs-20.19.5/bin/node&quot; &quot;/nix/store/gs8kisl93z89i3znrls96v6ixnid5w7w-node-gyp-12.1.0/lib/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /nix/var/nix/builds/nix-76390-4027028798/source/node_modules/mountutils
npm error gyp ERR! node -v v20.19.5
npm error gyp ERR! node-gyp -v v12.1.0
npm error gyp ERR! not ok
npm error A complete log of this run can be found in: /nix/var/nix/builds/nix-76390-4027028798/cache/_logs/2025-11-23T11_07_56_396Z-debug-0.log</pre>

---

Error logs: `aarch64-darwin`

balena-cli
<pre>└────────────────────────────────────────────────────────┘
Did not find version 23.2.0 in the output of the command /nix/store/3j0gypbzs35izvmz0q6i227a9r046hc7-balena-cli-23.2.0/bin/balena --version
-----------------------------------------------------------------------------
[Warn] Node.js version &quot;20.19.5&quot; does not satisfy requirement &quot;&gt;=24.11.0 &lt;25&quot;
[Warn] This may cause unexpected behavior.
-----------------------------------------------------------------------------
No such file or directory: /var/empty/.balena/cachedReleaseTimestamps

Additional information may be available with the `--debug` flag.

For further help or support, visit:
https://www.balena.io/docs/reference/balena-cli/#support-faq-and-troubleshooting

┌────────────────────────────────────────────────────────┐
│             balena-cli update check failed             │
│          Try running with sudo or get access           │
│          to the local update config store via          │
│ sudo chown -R $USER:$(id -gn $USER) /var/empty/.config │
└────────────────────────────────────────────────────────┘</pre>
