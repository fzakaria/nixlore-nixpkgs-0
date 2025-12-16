From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-duo: init at 8.57.1
Date: Tue, 16 Dec 2025 14:07:15 +0000
Message-ID: <468179.c3660716498@nixpkgs.nixlore.dev>
In-Reply-To: <468179@nixpkgs.nixlore.dev>
References: <468179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468179#issuecomment-3660716498
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468179`
Commit: [`814895429bf280a6fdf63aca7170b8e5a39eeca7`](https://github.com/NixOS/nixpkgs/commit/814895429bf280a6fdf63aca7170b8e5a39eeca7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/814895429bf280a6fdf63aca7170b8e5a39eeca7..pull/468179/head))
Merge: [`6dfe7f179e3d926af9221a9a6e7da2590d558062`](https://github.com/NixOS/nixpkgs/commit/6dfe7f179e3d926af9221a9a6e7da2590d558062)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/20268803957

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitlab-duo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitlab-duo

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gitlab-duo

---

Error logs: `x86_64-darwin`

gitlab-duo
<pre>npm error /nix/build/nix-7677-699074474/source/node_modules/deasync/node_modules/node-addon-api/napi.h:806:39: error: in-class initializer for static data member is not a constant expression
npm error   806 |     static const napi_typedarray_type unknown_array_type = static_cast&lt;napi_typedarray_type&gt;(-1);
npm error       |                                       ^                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
npm error /nix/build/nix-7677-699074474/source/node_modules/deasync/node_modules/node-addon-api/napi.h:806:60: note: integer value -1 is outside the valid range of values [0, 15] for the enumeration type &#x27;napi_typedarray_type&#x27;
npm error   806 |     static const napi_typedarray_type unknown_array_type = static_cast&lt;napi_typedarray_type&gt;(-1);
npm error       |                                                            ^
npm error 1 error generated.
npm error make: *** [deasync.target.mk:122: Release/obj.target/deasync/src/deasync.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/wfjyiwara336j7r1v0ia3kib8779wzwf-nodejs-22.21.1/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/wfjyiwara336j7r1v0ia3kib8779wzwf-nodejs-22.21.1/bin/node&quot; &quot;/nix/store/wfjyiwara336j7r1v0ia3kib8779wzwf-nodejs-22.21.1/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /nix/build/nix-7677-699074474/source/node_modules/deasync
npm error gyp ERR! node -v v22.21.1
npm error gyp ERR! node-gyp -v v11.2.0
npm error gyp ERR! not ok
npm error Build failed
npm error Log files were not written due to an error writing to the directory: /nix/store/ssqzz558rhgs3ygannlhjb99nfk3c47y-gitlab-duo-8.50.0-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gitlab-duo

---

Error logs: `aarch64-darwin`

gitlab-duo
<pre>===&gt; Starting CLI compilation process
===&gt; Creating empty directory: ./bin
===&gt; Building for target: bun-darwin-arm64
 [338ms]  minify   +97.35 KB (estimate)
  [91ms]  bundle  1 modules
 [567ms] compile  ./bin/duo-darwin-arm64
===&gt; Successfully built: ./bin/duo-darwin-arm64
===&gt; All builds completed successfully!
Finished npmBuildHook
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-6151-3576476828/ in /nix/store/9walwl1dv73l41d0kqj287lm5daaiidi-gitlab-duo-8.50.0...
patching script interpreter paths in /nix/store/9walwl1dv73l41d0kqj287lm5daaiidi-gitlab-duo-8.50.0
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 8.50.0 in the output of the command /nix/store/9walwl1dv73l41d0kqj287lm5daaiidi-gitlab-duo-8.50.0/bin/duo --version
</pre>
