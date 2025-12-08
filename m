From: "jamesward" <jamesward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: 2025.2.1 -> 2025.3.2
Date: Mon, 08 Dec 2025 16:06:27 +0000
Message-ID: <469024.c3627743363@nixpkgs.nixlore.dev>
In-Reply-To: <469024@nixpkgs.nixlore.dev>
References: <469024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469024#issuecomment-3627743363
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this release requires a new jetbrains jdk release. Seeing some errors in the log:
```
2025-12-08 09:04:22,775 [    900] SEVERE - #c.i.d.LoadingState - IntelliJ IDEA 2025.3  Build #IU-253.28294.334
2025-12-08 09:04:22,775 [    900] SEVERE - #c.i.d.LoadingState - JDK: 21.0.8; VM: OpenJDK 64-Bit Server VM; Vendor: JetBrains s.r.o.
2025-12-08 09:04:22,775 [    900] SEVERE - #c.i.d.LoadingState - OS: Linux
2025-12-08 09:04:22,775 [    900] SEVERE - #c.i.d.LoadingState - Plugin to blame: JetBrains AI Assistant version: 253.28294.337
2025-12-08 09:04:22,775 [    900] SEVERE - #c.i.d.LoadingState - Last Action: 
2025-12-08 09:04:22,784 [    909]   WARN - #c.i.s.c.i.StationSocketConnectionLoop - Discovery connection failed with NoSuchFileException (/run/user/1000/jb.station.sock)
2025-12-08 09:04:22,867 [    992]   WARN - #c.i.o.e.c.i.EditorColorsManagerImpl - resource not found: colorSchemes/SqlDefault.xml
2025-12-08 09:04:22,882 [   1007]   WARN - #c.i.o.e.c.i.EditorColorsManagerImpl - resource not found: colorSchemes/SqlDarcula.xml
2025-12-08 09:04:24,289 [   2414]   WARN - #c.i.o.f.i.EditorCompositeModelManager - Cannot use saved provider list (savedProviders={split-provider[text-editor;markdown-preview-editor]=[Element: <state/>]}, resolvedProvider=[])
JCEF_V(04:24:320): Can't find cef_server binary via System.getProperty('java.home'): file /nix/store/d6pslcl320dfkcjmimf4i65wjp3kdj08-jetbrains-jdk-jcef-21.0.8-b1148.57/lib/openjdk/lib/cef_server doesn't exist, 'java.home'=/nix/store/d6pslcl320dfkcjmimf4i65wjp3kdj08-jetbrains-jdk-jcef-21.0.8-b1148.57/lib/openjdk
JCEF_W(04:24:321): Can't find cef_server in bundled jbr (calculated path '/nix/store/abdm2aqaniyzlxnc1han2s75kmhrxc4c-idea-ultimate-2025.3/idea-ultimate/jbr/lib/cef_server' doesn't exist), cmd=/nix/store/abdm2aqaniyzlxnc1han2s75kmhrxc4c-idea-ultimate-2025.3/idea-ultimate/bin/.idea-wrapped
```
