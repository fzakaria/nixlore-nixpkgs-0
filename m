From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsx: update homepage
Date: Fri, 10 Jul 2026 11:20:56 +0000
Message-ID: <538881.c4934767479@nixpkgs.nixlore.dev>
In-Reply-To: <538881@nixpkgs.nixlore.dev>
References: <538881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538881#issuecomment-4934767479
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538881`
Commit: `265375fada15ab3e0a7cbd31f0482aa55d8be09d`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- element-desktop
- papra
- session-desktop
- tsx

---

tsx
<pre>10:52:15 ✔ tsx › Node 24.18.0 (full suite) › Loaders › Hooks › .ts and .mts (528ms)
10:52:16 ✔ tsx › Node 24.18.0 (full suite) › tsconfig › package type: undefined › detected tsconfig › invalid tsconfig should be ignored (687ms)
10:52:16 ✔ tsx › Node 24.18.0 (full suite) › tsconfig › package type: module › custom tsconfig › allowJs in tsconfig.json (655ms)
10:52:16 ✔ tsx › Node 24.18.0 (full suite) › tsconfig › package type: module › custom tsconfig › invalid tsconfig should error (666ms)
10:52:16 ✔ tsx › Node 24.18.0 (full suite) › tsconfig › package type: undefined › custom tsconfig › custom tsconfig (742ms)
10:52:16 ✔ tsx › Node 24.18.0 (full suite) › tsconfig › package type: undefined › custom tsconfig › invalid tsconfig should error (750ms)
10:52:16 ✔ tsx › Node 24.18.0 (full suite) › tsconfig › package type: undefined › detected tsconfig › tsconfig (798ms)
10:52:16 ✔ tsx › Node 24.18.0 (full suite) › tsconfig › package type: undefined › custom tsconfig › allowJs in tsconfig.json (815ms)
10:52:16 ✔ tsx › Node 24.18.0 (full suite) › tsconfig › package type: module › custom tsconfig › custom tsconfig (807ms)
10:52:16 ✔ tsx › Node 24.18.0 (full suite) › tsconfig › package type: undefined › detected tsconfig › tsconfig paths handle colon aliases and data URLs (839ms)
10:52:16 ✔ tsx › Node 24.18.0 (full suite) › tsconfig › package type: module › detected tsconfig › invalid tsconfig should be ignored (853ms)
10:52:16 ✔ tsx › Node 24.18.0 (full suite) › tsconfig › package type: module › detected tsconfig › paths can use ${configDir} without baseUrl (850ms)
10:52:16 ✔ tsx › Node 24.18.0 (full suite) › tsconfig › package type: undefined › detected tsconfig › paths can use ${configDir} without baseUrl (905ms)
10:52:16 ✔ tsx › Node 24.18.0 (full suite) › tsconfig › package type: module › detected tsconfig › tsconfig paths handle colon aliases and data URLs (911ms)
10:52:16 ✔ tsx › Node 24.18.0 (full suite) › tsconfig › package type: module › detected tsconfig › tsconfig (920ms)

22.1s
143 passed
2 failed
</pre>
