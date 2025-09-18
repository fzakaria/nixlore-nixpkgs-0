From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_graalvm-ce:_24.0.2_=E2=86=92_25.0.0?=
Date: Thu, 18 Sep 2025 19:24:23 +0000
Message-ID: <444049.c3309284131@nixpkgs.nixlore.dev>
In-Reply-To: <444049@nixpkgs.nixlore.dev>
References: <444049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444049#issuecomment-3309284131
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444049`
Commit: `96fc08be0ca88cd88cfbfee0e9140ffbc92609da`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mvnd

  :white_check_mark: 24 packages built:

- babashka
- babashka-unwrapped
- bbin
- certificate-ripper
- clj-kondo
- cljfmt
- cljstyle
- clojure-lsp
- cq
- dapl-native
- dbqn-native
- graalvmPackages.graalvm-ce
- graalvmPackages.graalvm-ce-musl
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

Error logs: `aarch64-linux`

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
[INFO] Total time:  0.961 s
[INFO] Finished at: 2025-09-18T19:23:10Z
[INFO] ------------------------------------------------------------------------
[ERROR] Failed to execute goal org.codehaus.gmavenplus:gmavenplus-plugin:4.2.0:execute (set-platform-properties) on project mvnd: Error occurred while calling a method on a Groovy class from classpath.: InvocationTargetException: BUG! exception in phase 'semantic analysis' in source unit 'Script1.groovy' Unsupported class file major version 69 -> [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/MojoExecutionException
</pre>
