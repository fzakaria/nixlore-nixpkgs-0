From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Tue, 04 Nov 2025 10:20:47 +0000
Message-ID: <458083.c3485123304@nixpkgs.nixlore.dev>
In-Reply-To: <458083@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#issuecomment-3485123304
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well done for all the work! I modified the PR a bit to decouple changes a bit. With your version of the PR, and with mine I get build errors:
```
[INFO] tuxguitar-synth-export 9.99-SNAPSHOT ............... SKIPPED
[INFO] tuxguitar-debug-helper 9.99-SNAPSHOT ............... SKIPPED
[INFO] tuxguitar-tray-swt 9.99-SNAPSHOT ................... SKIPPED
[INFO] tuxguitar-alsa 9.99-SNAPSHOT ....................... SKIPPED
[INFO] tuxguitar-alsa-linux 9.99-SNAPSHOT ................. SKIPPED
[INFO] tuxguitar-jack 9.99-SNAPSHOT ....................... SKIPPED
[INFO] tuxguitar-jack-ui 9.99-SNAPSHOT .................... SKIPPED
[INFO] tuxguitar-jack-linux 9.99-SNAPSHOT ................. SKIPPED
[INFO] tuxguitar-fluidsynth 9.99-SNAPSHOT ................. SKIPPED
[INFO] tuxguitar-fluidsynth-linux 9.99-SNAPSHOT ........... SKIPPED
[INFO] tuxguitar-synth-lv2 9.99-SNAPSHOT .................. SKIPPED
[INFO] tuxguitar-synth-lv2-linux 9.99-SNAPSHOT ............ SKIPPED
[INFO] tuxguitar-linux-swt 9.99-SNAPSHOT .................. SKIPPED
[INFO] ------------------------------------------------------------------------
[INFO] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  18.160 s
[INFO] Finished at: 2025-11-04T10:18:34Z
[INFO] ------------------------------------------------------------------------
[ERROR] Failed to execute goal org.apache.maven.plugins:maven-dependency-plugin:3.7.0:go-offline (default-cli) on project tuxguitar-ui-toolkit-swt: org.eclipse.aether.resolution.DependencyResolutionException: The following artifacts could not be resolved: org.eclipse.swt:org.eclipse.swt.gtk.linux:jar:4.36 (absent): Could not find artifact org.eclipse.swt:org.eclipse.swt.gtk.linux:jar:4.36 in central (https://repo.maven.apache.org/maven2) -> [Help 1]
[ERROR] 
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR] 
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/MojoExecutionException
[ERROR] 
[ERROR] After correcting the problems, you can resume the build with the command
[ERROR]   mvn <args> -rf :tuxguitar-ui-toolkit-swt
```
