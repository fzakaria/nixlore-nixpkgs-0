From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_blockbench_4.12.6_=E2=86=92_5.0.3?=
Date: Fri, 31 Oct 2025 19:19:05 +0000
Message-ID: <457330.c3474587885@nixpkgs.nixlore.dev>
In-Reply-To: <457330@nixpkgs.nixlore.dev>
References: <457330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457330#issuecomment-3474587885
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently does not build:
```
       > npm error Missing script: "bundle"
       > npm error
       > npm error To see a list of scripts, run:
       > npm error   npm run
       > npm error Log files were not written due to an error writing to the directory: /nix/store/5igh8lig9p69xc2xfyw9612jb3ff5nsb-blockbench-5.0.3-npm-deps/_logs
       > npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
       >
       > ERROR: `npm build` failed
       >
       > Here are a few things you can try, depending on the error:
       > 1. Make sure your build script (bundle) exists
       >   If there is none, set `dontNpmBuild = true`.
       > 2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation
       >   See https://github.com/webpack/webpack/issues/14532 for more information.
       >
       For full logs, run 'nix log /nix/store/q6kh0ycnn8naqn6h2kg8c5nfshnc3nya-blockbench-5.0.3.drv'.
```
