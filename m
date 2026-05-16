From: "gefla" <gefla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akkoma-admin-fe: use cctools libtool on darwin to fix node-sass build
Date: Sat, 16 May 2026 19:04:10 +0000
Message-ID: <521010.r4304114307@nixpkgs.nixlore.dev>
In-Reply-To: <521010@nixpkgs.nixlore.dev>
References: <521010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521010#pullrequestreview-4304114307
X-GitHub-Login: gefla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 521010`
Commit: `6e7e69cc2551a3d0de311e4a90f8660caa020bd1`

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- akkoma-admin-fe

No binary to run. When I open the index.html I get a login form that looks fine to me.
```
[nix-shell:~/.cache/nixpkgs-review/pr-521010]$ ls -R results/akkoma-admin-fe-aarch64-darwin
results/akkoma-admin-fe-aarch64-darwin:
app.362c695c.css	 chunk-0c60.f6ea9542.css  chunk-2be3.5916f945.css  chunk-4096.44f9aaeb.css  chunk-4995.9043879e.css  chunk-7c11.9500421d.css	   chunk-libs.d9c4cf91.css  static
chunk-09b1.8b382daa.css  chunk-1a25.238eff64.css  chunk-305b.d0b5b6d1.css  chunk-42d5.93a0e3a5.css  chunk-68b6.bf1bb531.css  chunk-8f3f.271cb496.css	   favicon.ico
chunk-0c3d.66ca956f.css  chunk-1f80.c2d28819.css  chunk-31b9.6c69d9aa.css  chunk-45ed.8c2d06de.css  chunk-78dc.81464014.css  chunk-elementUI.879e6671.css  index.html

results/akkoma-admin-fe-aarch64-darwin/static:
fonts  js

results/akkoma-admin-fe-aarch64-darwin/static/fonts:
element-icons.535877f.woff  element-icons.732389d.ttf

results/akkoma-admin-fe-aarch64-darwin/static/js:
7zzA.a9075d5d.js	    chunk-0c3d.bcc8ef10.js	chunk-1f80.594b3de4.js	    chunk-38c6.b0618996.js	chunk-4995.d489cc6c.js	    chunk-8f3f.1e51d808.js	     oAJy.25bb7cc7.js
7zzA.a9075d5d.js.map	    chunk-0c3d.bcc8ef10.js.map	chunk-1f80.594b3de4.js.map  chunk-38c6.b0618996.js.map	chunk-4995.d489cc6c.js.map  chunk-8f3f.1e51d808.js.map	     oAJy.25bb7cc7.js.map
JEtC.f9ba4594.js	    chunk-0c60.8aee8fef.js	chunk-2be3.fb41b603.js	    chunk-4096.0cf6fc65.js	chunk-68b6.652f07e4.js	    chunk-9969.545fa19a.js	     runtime.f210af77.js
JEtC.f9ba4594.js.map	    chunk-0c60.8aee8fef.js.map	chunk-2be3.fb41b603.js.map  chunk-4096.0cf6fc65.js.map	chunk-68b6.652f07e4.js.map  chunk-9969.545fa19a.js.map	     runtime.f210af77.js.map
app.562497ce.js		    chunk-16d0.2c4b3e39.js	chunk-305b.60c31f34.js	    chunk-42d5.eba9f584.js	chunk-78dc.c798fa5a.js	    chunk-elementUI.405adc2e.js
app.562497ce.js.map	    chunk-16d0.2c4b3e39.js.map	chunk-305b.60c31f34.js.map  chunk-42d5.eba9f584.js.map	chunk-78dc.c798fa5a.js.map  chunk-elementUI.405adc2e.js.map
chunk-09b1.02b2c0b2.js	    chunk-1a25.424ca3d8.js	chunk-31b9.f4676fc7.js	    chunk-45ed.7dce1b24.js	chunk-7c11.fa3667eb.js	    chunk-libs.55ab186b.js
chunk-09b1.02b2c0b2.js.map  chunk-1a25.424ca3d8.js.map	chunk-31b9.f4676fc7.js.map  chunk-45ed.7dce1b24.js.map	chunk-7c11.fa3667eb.js.map  chunk-libs.55ab186b.js.map
```

Reviewed-by: gefla <gefla@users.noreply.github.com>
