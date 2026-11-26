From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nuvio-desktop: init at 0.1.39-alpha, nuvio-engine: init at 0.1.7
Date: Thu, 26 Nov 2026 23:01:03 +0000
Message-ID: <543092.c7205181662@nixpkgs.nixlore.dev>
In-Reply-To: <543092@nixpkgs.nixlore.dev>
References: <543092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543092#issuecomment-7205181662
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543092`
Commit: `2b19ae53d42303f5e213b24e93c9e822a0b1a826`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- nuvio-desktop

  ✅ 1 package built:

- nuvio-engine

---

nuvio-desktop
<pre>     Searched in the following locations:
       - https://repo.maven.apache.org/maven2/org/jetbrains/kotlin/kotlin-stdlib/2.4.21/kotlin-stdlib-2.4.21.pom
       - https://plugins.gradle.org/m2/org/jetbrains/kotlin/kotlin-stdlib/2.4.21/kotlin-stdlib-2.4.21.pom
     Required by:
         buildscript of root project &#x27;Nuvio&#x27; &gt; androidx.baselineprofile:androidx.baselineprofile.gradle.plugin:1.5.0 &gt; androidx.benchmark:benchmark-baseline-profile-gradle-plugin:1.5.0
   &gt; Could not find org.jetbrains.kotlin:kotlin-stdlib:2.4.21.
     Searched in the following locations:
       - https://repo.maven.apache.org/maven2/org/jetbrains/kotlin/kotlin-stdlib/2.4.21/kotlin-stdlib-2.4.21.pom
       - https://plugins.gradle.org/m2/org/jetbrains/kotlin/kotlin-stdlib/2.4.21/kotlin-stdlib-2.4.21.pom
     Required by:
         buildscript of root project &#x27;Nuvio&#x27; &gt; com.android.application:com.android.application.gradle.plugin:9.2.0 &gt; com.android.tools.build:gradle:9.2.0 &gt; com.android.tools.build.jetifier:jetifier-processor:1.0.0-beta10
         buildscript of root project &#x27;Nuvio&#x27; &gt; com.android.application:com.android.application.gradle.plugin:9.2.0 &gt; com.android.tools.build:gradle:9.2.0 &gt; com.android.tools.build.jetifier:jetifier-core:1.0.0-beta10

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 19s</pre>
