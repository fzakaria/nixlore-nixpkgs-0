From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openjdk25: init at 25+36
Date: Fri, 26 Sep 2025 14:56:18 +0000
Message-ID: <446346.c3339061418@nixpkgs.nixlore.dev>
In-Reply-To: <446346@nixpkgs.nixlore.dev>
References: <446346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446346#issuecomment-3339061418
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446346`
Commit: `1a251700b73b9bf19d24782192a521ee3d0e94d6`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- openjfx25

  :white_check_mark: 5 packages built:

- jdk25 (openjdk25)
- jdk25.debug (openjdk25.debug)
- jdk25_headless (openjdk25_headless)
- jdk25_headless.debug (openjdk25_headless.debug)
- jre25_minimal

---

Error logs: `aarch64-linux`

openjfx25
<pre>   > Could not find :org.eclipse.swt.gtk.linux.aarch64_3.124.200.v20231113-1355:.
     Searched in the following locations:
       - https://download.eclipse.org/eclipse/updates/4.30/R-4.30-202312010110/plugins/org.eclipse.swt.gtk.linux.aarch64_3.124.200.v20231113-1355.jar
     Required by:
         project :swt

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.3/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 1m 22s
50 actionable tasks: 50 executed</pre>
