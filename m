From: "jamesward" <jamesward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: 2025.2.1 -> 2025.3.2
Date: Sun, 14 Dec 2025 18:44:02 +0000
Message-ID: <469024.c3651802739@nixpkgs.nixlore.dev>
In-Reply-To: <469024@nixpkgs.nixlore.dev>
References: <469024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469024#issuecomment-3651802739
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased on the lastest master with #469104 but I'm still seeing some AI Assistant errors related to jcef:
```
2025-12-14 11:35:12,319 [    817] SEVERE - #c.i.d.LoadingState - IntelliJ IDEA 2025.3  Build #IU-253.28294.334
2025-12-14 11:35:12,319 [    817] SEVERE - #c.i.d.LoadingState - JDK: 21.0.9; VM: OpenJDK 64-Bit Server VM; Vendor: JetBrains s.r.o.
2025-12-14 11:35:12,319 [    817] SEVERE - #c.i.d.LoadingState - OS: Linux
2025-12-14 11:35:12,320 [    818] SEVERE - #c.i.d.LoadingState - Plugin to blame: JetBrains AI Assistant version: 253.28294.360
2025-12-14 11:35:12,320 [    818] SEVERE - #c.i.d.LoadingState - Last Action: 
2025-12-14 11:35:12,419 [    917]   WARN - #c.i.o.e.c.i.EditorColorsManagerImpl - resource not found: colorSchemes/SqlDefault.xml
2025-12-14 11:35:12,440 [    938]   WARN - #c.i.o.e.c.i.EditorColorsManagerImpl - resource not found: colorSchemes/SqlDarcula.xml
2025-12-14 11:35:13,844 [   2342]   WARN - #c.i.o.f.i.EditorCompositeModelManager - Cannot use saved provider list (savedProviders={split-provider[text-editor;markdown-preview-editor]=[Element: <state/>]}, resolvedProvider=[])
JCEF_V(35:13:864): Can't find cef_server binary via System.getProperty('java.home'): file /nix/store/wmb37z0590x8l85awb7h6yyfhk3ws99k-jetbrains-jdk-jcef-21.0.9-b1163.86/lib/openjdk/lib/cef_server doesn't exist, 'java.home'=/nix/store/wmb37z0590x8l85awb7h6yyfhk3ws99k-jetbrains-jdk-jcef-21.0.9-b1163.86/lib/openjdk
JCEF_W(35:13:865): Can't find cef_server in bundled jbr (calculated path '/nix/store/b7i2s342pfzz3sd5dw7yakay1zvf3q6d-idea-ultimate-2025.3/idea-ultimate/jbr/lib/cef_server' doesn't exist), cmd=/nix/store/b7i2s342pfzz3sd5dw7yakay1zvf3q6d-idea-ultimate-2025.3/idea-ultimate/bin/.idea-wrapped
```
