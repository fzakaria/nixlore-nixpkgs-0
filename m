From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] winboat: Fix build by specifying dependency versions
Date: Sat, 11 Apr 2026 03:17:34 +0000
Message-ID: <508821.c4228043624@nixpkgs.nixlore.dev>
In-Reply-To: <508821@nixpkgs.nixlore.dev>
References: <508821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508821#issuecomment-4228043624
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 508821`
Commit: `4e2a49a84c328a8388d388da022c4e35e8bed6d2`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- winboat

---

Error logs: `x86_64-linux`

winboat
<pre>Validating consistency between /build/source/package-lock.json and /nix/store/irxx3f9kdv8xvbjkg8ply5nlr4sfxi2a-winboat-0.9.0-npm-deps/package-lock.json
Fixing lockfile
Making cache writable
Setting npm_config_cache to /build/cache
Installing dependencies
npm error code EBADENGINE
npm error engine Unsupported engine
npm error engine Not compatible with your version of node/npm: winboat@0.9.0
npm error notsup Not compatible with your version of node/npm: winboat@0.9.0
npm error notsup Required: {&quot;node&quot;:&quot;&gt;=23.6.0&quot;}
npm error notsup Actual:   {&quot;npm&quot;:&quot;10.9.7&quot;,&quot;node&quot;:&quot;v22.22.2&quot;}
npm error A complete log of this run can be found in: /build/cache/_logs/2026-04-11T03_17_32_304Z-debug-0.log

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won&#x27;t help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ &quot;--legacy-peer-deps&quot; ]`
</pre>
