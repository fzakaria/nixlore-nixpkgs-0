From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photon-geocoder: init at 1.1.0
Date: Thu, 14 May 2026 06:48:57 +0000
Message-ID: <520015.c4448343455@nixpkgs.nixlore.dev>
In-Reply-To: <520015@nixpkgs.nixlore.dev>
References: <520015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520015#issuecomment-4448343455
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not quite sure what the issue is with darwin here, I assume this has something to do with __darwinAllowLocalNetworking?

```
photon-geocoder> Welcome to Gradle 8.14.4!
photon-geocoder> 
photon-geocoder> Here are the highlights of this release:
photon-geocoder>  - Java 24 support
photon-geocoder>  - GraalVM Native Image toolchain selection
photon-geocoder>  - Enhancements to test reporting
photon-geocoder>  - Build Authoring improvements
photon-geocoder> 
photon-geocoder> For more details see https://docs.gradle.org/8.14.4/release-notes.html
photon-geocoder> 
photon-geocoder> To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/8.14.4/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle documentation.
photon-geocoder> 
photon-geocoder> FAILURE: Build failed with an exception.
photon-geocoder> 
photon-geocoder> * What went wrong:
photon-geocoder> Could not connect to the Gradle daemon.
photon-geocoder> Daemon uid: bd431bd9-cd73-4e6f-8552-56456a46a329 with diagnostics:
photon-geocoder> Daemon pid: 12405
photon-geocoder>   log file: /nix/build/nix-6151-4009735703/tmp.ekp7IWsX2Q/daemon/8.14.4/daemon-12405.out.log
photon-geocoder> ----- Last 20 lines from daemon log file - daemon-12405.out.log -----
photon-geocoder> 2026-05-14T06:17:02.426+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Ignoring remote address on loopback interface /fe80:0:0:0:0:0:0:1%lo0
photon-geocoder> 2026-05-14T06:17:02.426+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Adding loopback address /0:0:0:0:0:0:0:1%lo0
photon-geocoder> 2026-05-14T06:17:02.426+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Adding loopback address /127.0.0.1
```
