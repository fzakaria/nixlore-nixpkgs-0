From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven.buildMavenPackage: use maven's jdk by default
Date: Sat, 31 Oct 2026 21:28:29 +0000
Message-ID: <578013.c6549365637@nixpkgs.nixlore.dev>
In-Reply-To: <578013@nixpkgs.nixlore.dev>
References: <578013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578013#issuecomment-6549365637
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578013`
Commit: `fbefc909458807ef5931aae85c38d10ce3306cdf`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- digital
- jol
- ninjabrain-bot

  ✅ 69 packages built:

- apgdiff
- certificate-ripper
- checkstyle
- authentik-outposts.radius
- authentik-outposts.proxy
- exificient
- filius
- fop
- forge-mtg
- authentik-outposts.ldap
- gol
- bytecode-viewer
- h2
- gpsbabel-gui
- igraph_0
- jchempaint
- jmc2obj
- joularjx
- jpmml-evaluator
- jsign
- jugglinglab
- hal-hardware-analyzer
- keycloak-config-cli
- keycloakPlugins.keycloak-2fa-app-authenticator
- keycloakPlugins.keycloak-2fa-email-authenticator
- keycloakPlugins.keycloak-2fa-sms-authenticator
- keycloakPlugins.keycloak-discord
- keycloakPlugins.keycloak-enforce-mfa-authenticator
- keycloakPlugins.keycloak-home-idp-discovery
- keycloakPlugins.keycloak-magic-link
- keycloakPlugins.keycloak-orgs
- keycloakPlugins.keycloak-remember-me-authenticator
- keycloakPlugins.keycloak-restrict-client-auth
- keycloakPlugins.keycloak-secrets-vault-provider
- kotlin-interactive-shell
- lizzieyzy
- ghidra-extensions.ghidra-delinker-extension
- mariadb-connector-java
- megabasterd
- miktex
- mmj2
- mustang-cli
- clevis
- open-pdf-sign
- openapi-generator-cli
- opendataloader-pdf
- polyglot
- rep (kakounePlugins.rep)
- s3proxy
- schemaspy
- sonar-scanner-cli
- sonar-scanner-cli-minimal
- sqlline
- swagger-codegen3
- tabula-java
- tang
- disorderfs
- trimmomatic
- asciidoc-full
- verapdf
- verapdf-gui
- asciidoc-full-with-plugins
- zxing
- luksmeta
- ns-usbloader
- warpgate
- vatprism
- tinymediamanager
- authentik

---

Error logs: `x86_64-linux`

digital
<pre>[INFO]
[ERROR] Tests run: 820, Failures: 0, Errors: 11, Skipped: 0
[INFO]
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  49.553 s
[INFO] Finished at: 2026-10-31T20:42:03Z
[INFO] ------------------------------------------------------------------------
[ERROR] Failed to execute goal org.apache.maven.plugins:maven-surefire-plugin:3.0.0-M1:test (default-test) on project digital: There are test failures.
[ERROR]
[ERROR] Please refer to /build/source/target/surefire-reports for the individual test results.
[ERROR] Please refer to dump files (if any exist) [date].dump, [date]-jvmRun[N].dump and [date].dumpstream.
[ERROR] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/MojoFailureException</pre>

jol
<pre>[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  15.938 s
[INFO] Finished at: 2026-10-31T20:42:20Z
[INFO] ------------------------------------------------------------------------
[ERROR] Failed to execute goal org.apache.maven.plugins:maven-surefire-plugin:3.0.0-M5:test (tests-minus-coops-1g) on project jol-core: There are test failures.
[ERROR]
[ERROR] Please refer to /build/source/jol-core/target/surefire-reports for the individual test results.
[ERROR] Please refer to dump files (if any exist) [date].dump, [date]-jvmRun[N].dump and [date].dumpstream.
[ERROR] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/MojoFailureException
[ERROR]
[ERROR] After correcting the problems, you can resume the build with the command
[ERROR]   mvn &lt;args&gt; -rf :jol-core</pre>

ninjabrain-bot
<pre>[INFO]
[ERROR] Tests run: 116, Failures: 0, Errors: 19, Skipped: 7
[INFO]
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  10.786 s
[INFO] Finished at: 2026-10-31T20:42:32Z
[INFO] ------------------------------------------------------------------------
[ERROR] Failed to execute goal org.apache.maven.plugins:maven-surefire-plugin:2.22.0:test (default-test) on project ninjabrainbot: There are test failures.
[ERROR]
[ERROR] Please refer to /build/source/target/surefire-reports for the individual test results.
[ERROR] Please refer to dump files (if any exist) [date]-jvmRun[N].dump, [date].dumpstream and [date]-jvmRun[N].dumpstream.
[ERROR] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/MojoFailureException</pre>
