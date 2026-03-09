From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl-lsp: init at 0.6.0
Date: Mon, 09 Mar 2026 08:02:07 +0000
Message-ID: <497181.c4021874830@nixpkgs.nixlore.dev>
In-Reply-To: <497181@nixpkgs.nixlore.dev>
References: <497181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497181#issuecomment-4021874830
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497181`
Commit: [`7b21af67ac94c80c08e48d79d146170154c5732b`](https://github.com/NixOS/nixpkgs/commit/7b21af67ac94c80c08e48d79d146170154c5732b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b21af67ac94c80c08e48d79d146170154c5732b..pull/497181/head))
Merge: [`20dba9aeff60925c2cdad78a6c02845ef8e63040`](https://github.com/NixOS/nixpkgs/commit/20dba9aeff60925c2cdad78a6c02845ef8e63040)

Logs: https://github.com/matdibu/nixpkgs-review-gha/actions/runs/22843412977

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pkl-lsp

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pkl-lsp

---

Error logs: `aarch64-linux`

pkl-lsp
<pre>        Searched in the following locations:
          - https://repo.maven.apache.org/maven2/org/pkl-lang/pkl-cli-linux-aarch64/0.31.0/pkl-cli-linux-aarch64-0.31.0.pom
        Required by:
            root project &#x27;pkl-lsp&#x27;

* Try:
&gt; If the artifact you are trying to retrieve can be found in the repository but without metadata in &#x27;Maven POM&#x27; format, you need to adjust the &#x27;metadataSources { ... }&#x27; of the repository declaration.
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.3.1/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 10s
9 actionable tasks: 9 up-to-date</pre>

---
### `x86_64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- pkl-lsp

---

Error logs: `x86_64-darwin`

pkl-lsp
<pre>        Searched in the following locations:
          - https://repo.maven.apache.org/maven2/org/pkl-lang/pkl-cli-macos-amd64/0.31.0/pkl-cli-macos-amd64-0.31.0.pom
        Required by:
            root project &#x27;pkl-lsp&#x27;

* Try:
&gt; If the artifact you are trying to retrieve can be found in the repository but without metadata in &#x27;Maven POM&#x27; format, you need to adjust the &#x27;metadataSources { ... }&#x27; of the repository declaration.
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.3.1/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 32s
9 actionable tasks: 9 up-to-date</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- pkl-lsp

---

Error logs: `aarch64-darwin`

pkl-lsp
<pre>        Searched in the following locations:
          - https://repo.maven.apache.org/maven2/org/pkl-lang/pkl-cli-macos-aarch64/0.31.0/pkl-cli-macos-aarch64-0.31.0.pom
        Required by:
            root project &#x27;pkl-lsp&#x27;

* Try:
&gt; If the artifact you are trying to retrieve can be found in the repository but without metadata in &#x27;Maven POM&#x27; format, you need to adjust the &#x27;metadataSources { ... }&#x27; of the repository declaration.
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.3.1/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 11s
9 actionable tasks: 9 up-to-date</pre>
