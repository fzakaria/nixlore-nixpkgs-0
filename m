From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gradio: 6.9.0 -> 6.19.0
Date: Fri, 29 May 2026 01:13:15 +0000
Message-ID: <525155.c4569617479@nixpkgs.nixlore.dev>
In-Reply-To: <525155@nixpkgs.nixlore.dev>
References: <525155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525155#issuecomment-4569617479
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
npm error code EAI_AGAIN
npm error syscall getaddrinfo
npm error errno EAI_AGAIN
npm error request to https://registry.npmjs.org/http-proxy failed, reason: getaddrinfo EAI_AGAIN registry.npmjs.org
npm error A complete log of this run can be found in: /build/.home/.npm/_logs/2026-05-29T01_00_50_201Z-debug-0.log
node:internal/errors:985
python3.13-gradio-sans-reverse-dependencies>   const err = new Error(message);
python3.13-gradio-sans-reverse-dependencies>               ^
python3.13-gradio-sans-reverse-dependencies>
python3.13-gradio-sans-reverse-dependencies> Error: Command failed: npm install --production
python3.13-gradio-sans-reverse-dependencies>     at genericNodeError (node:internal/errors:985:15)
python3.13-gradio-sans-reverse-dependencies>     at wrappedFn (node:internal/errors:539:14)
python3.13-gradio-sans-reverse-dependencies>     at checkExecSyncError (node:child_process:925:11)
python3.13-gradio-sans-reverse-dependencies>     at execSync (node:child_process:997:15)
python3.13-gradio-sans-reverse-dependencies>     at file:///build/source/js/app/after_build.js:24:1
python3.13-gradio-sans-reverse-dependencies>     at ModuleJob.run (node:internal/modules/esm/module_job:437:25)
python3.13-gradio-sans-reverse-dependencies>     at async node:internal/modules/esm/loader:639:26
python3.13-gradio-sans-reverse-dependencies>     at async asyncRunEntryPointWithESMLoader (node:internal/modules/run_main:101:5) {
python3.13-gradio-sans-reverse-dependencies>   status: 1,
python3.13-gradio-sans-reverse-dependencies>   signal: null,
python3.13-gradio-sans-reverse-dependencies>   output: [ null, null, null ],
python3.13-gradio-sans-reverse-dependencies>   pid: 4498,
python3.13-gradio-sans-reverse-dependencies>   stdout: null,
python3.13-gradio-sans-reverse-dependencies>   stderr: null
python3.13-gradio-sans-reverse-dependencies> }
python3.13-gradio-sans-reverse-dependencies>
python3.13-gradio-sans-reverse-dependencies> Node.js v24.15.0
python3.13-gradio-sans-reverse-dependencies> /build/source/js/app:
python3.13-gradio-sans-reverse-dependencies>  ERR_PNPM_RECURSIVE_RUN_FIRST_FAIL  @self/app@2.2.0 build: `vite build && node after_build.js && node cleanup_build.js --emptyOutDir`
python3.13-gradio-sans-reverse-dependencies> Exit status 1
```
got the same on a different host on a different network...
