From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Mon, 09 Feb 2026 17:51:04 +0000
Message-ID: <464258.c3873079353@nixpkgs.nixlore.dev>
In-Reply-To: <464258@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#issuecomment-3873079353
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464258`
Commit: [`7d3cf653da6c4e940ab8577ac72a86d0788b716e`](https://github.com/NixOS/nixpkgs/commit/7d3cf653da6c4e940ab8577ac72a86d0788b716e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d3cf653da6c4e940ab8577ac72a86d0788b716e..pull/464258/head))
Merge: [`501ea58f311b65e59593ff8a1122c7d406d9e980`](https://github.com/NixOS/nixpkgs/commit/501ea58f311b65e59593ff8a1122c7d406d9e980)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/21835040695

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rollo-printer

---
### `aarch64-linux`

  :x: 1 package failed to build:

- rollo-printer

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- rollo-printer

---

Error logs: `aarch64-darwin`

rollo-printer
<pre>  &quot;_cupsRasterReadHeader2&quot;, referenced from:
      _main in rastertorollo.o
  &quot;_cupsRasterReadPixels&quot;, referenced from:
      _main in rastertorollo.o
  &quot;_ppdClose&quot;, referenced from:
      _main in rastertorollo.o
  &quot;_ppdErrorString&quot;, referenced from:
      _main in rastertorollo.o
  &quot;_ppdFindMarkedChoice&quot;, referenced from:
      _start_page in rastertorollo.o
      _end_page in rastertorollo.o
  &quot;_ppdLastError&quot;, referenced from:
      _main in rastertorollo.o
  &quot;_ppdMarkDefaults&quot;, referenced from:
      _main in rastertorollo.o
  &quot;_ppdOpenFile&quot;, referenced from:
      _main in rastertorollo.o
ld: symbol(s) not found for architecture x86_64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:94: rastertorollo] Error 1</pre>
