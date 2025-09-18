From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_graalvm-ce:_24.0.2_=E2=86=92_25.0.0?=
Date: Thu, 18 Sep 2025 16:34:56 +0000
Message-ID: <444049.c3308461960@nixpkgs.nixlore.dev>
In-Reply-To: <444049@nixpkgs.nixlore.dev>
References: <444049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444049#issuecomment-3308461960
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444049`
Commit: `278f76b99dd7ec75ed97783388dc14230c08fb0e`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- mvnd

  :white_check_mark: 21 packages built:

- babashka
- babashka-unwrapped
- bbin
- certificate-ripper
- clj-kondo
- cljfmt
- cljstyle
- clojure-lsp
- cq
- graalvmPackages.graalvm-ce
- jet
- keylight-cli
- neil
- scala-update
- tests.writers.bin.babashka
- tests.writers.simple.babashka
- tests.writers.wrapping.babashka
- tests.writers.wrapping.babashka-bin
- vscode-extensions.betterthantomorrow.calva
- yamlscript
- zprint

---

Error logs: `aarch64-darwin`

mvnd
<pre>[INFO] Maven Daemon - Helper Agent ........................ SKIPPED
[INFO] Maven Daemon - Common .............................. SKIPPED
[INFO] Maven Daemon - Logging ............................. SKIPPED
[INFO] Maven Daemon - Client .............................. SKIPPED
[INFO] Maven Daemon - Daemon .............................. SKIPPED
[INFO] Maven Daemon - Distribution ........................ SKIPPED
[INFO] ------------------------------------------------------------------------
[INFO] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  14.387 s
[INFO] Finished at: 2025-09-18T16:29:56Z
[INFO] ------------------------------------------------------------------------
[ERROR] Failed to execute goal org.codehaus.gmavenplus:gmavenplus-plugin:4.2.0:execute (set-platform-properties) on project mvnd: Error occurred while calling a method on a Groovy class from classpath.: InvocationTargetException: BUG! exception in phase &#x27;semantic analysis&#x27; in source unit &#x27;Script1.groovy&#x27; Unsupported class file major version 69 -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/MojoExecutionException
</pre>
