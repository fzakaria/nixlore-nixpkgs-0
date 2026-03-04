From: "bentenjamin" <bentenjamin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazarus: 4.4-0 -> 4.6-0
Date: Wed, 04 Mar 2026 18:34:17 +0000
Message-ID: <496619.c3999394450@nixpkgs.nixlore.dev>
In-Reply-To: <496619@nixpkgs.nixlore.dev>
References: <496619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496619#issuecomment-3999394450
X-GitHub-Login: bentenjamin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496619`
Commit: `ae572364e31c159ce16f7e036bc96fd343528886`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- cudatext (cudatext-qt)
- cudatext-gtk
- ddrescueview
- doublecmd
- goverlay
- goverlay.man
- lazpaint
- pascube
- peazip
- transgui

  :white_check_mark: 6 packages built:

- kdePackages.libqtpas (qt6Packages.libqtpas)
- lazarus
- lazarus-qt5
- lazarus-qt6
- libsForQt5.libqtpas (plasma5Packages.libqtpas)
- tomboy-ng

---

Error logs: `x86_64-linux`

cudatext
<pre>Hint: (lazarus) Fallback output directory of LCL: /build/source/lazarus/lib/units/x86_64-linux/qt5
Hint: (lazarus) Missing state file of LCL 4.6: /build/source/lazarus/lib/units/x86_64-linux/qt5/lcl.compiled
[FORMS.PP] ExceptionOccurred
  Sender=EThread
  Exception=Failed to create new thread
  Stack trace:
  $0000000000445286
  $00000000004456A1
  $000000000097AEE4
  $0000000000979048
  $0000000000513D5A
  $000000000058C082
  $000000000058C4AE
  $0000000000404E61
  $0000000000403E63
  $000000000040399F
  $00000000004092ED
  $000000000040C1ED
Exception at 0000000000445286: EThread:
Failed to create new thread.</pre>

cudatext-gtk
<pre>Hint: (lazarus) Missing state file of BGRABitmapPack 11.5.6: /build/source/bgrabitmap/bgrabitmap/lib/x86_64-linux-gtk2-3.2.2/bgrabitmappack.compiled
Hint: (lazarus) normal output directory of package BGRABitmapPack 11.5.6 is not writable: &quot;/build/source/bgrabitmap/bgrabitmap/lib/x86_64-linux-gtk2-3.2.2/&quot;
Hint: (lazarus) Fallback output directory of BGRABitmapPack: /build/source/lazarus/lib/BGRABitmapPack/lib/x86_64-linux-gtk2-3.2.2
Hint: (lazarus) Missing state file of BGRABitmapPack 11.5.6: /build/source/lazarus/lib/BGRABitmapPack/lib/x86_64-linux-gtk2-3.2.2/bgrabitmappack.compiled
[FORMS.PP] ExceptionOccurred
  Sender=EThread
  Exception=Failed to create new thread
  Stack trace:
  $0000000000445286
  $00000000004456A1
  $000000000097AEE4
  $0000000000979048
  $000000000058D38D
  $0000000000404E61
  $0000000000403E63
  $000000000040399F
  $00000000004092ED
  $000000000040C1ED
Exception at 0000000000445286: EThread:
Failed to create new thread.</pre>

ddrescueview
<pre>Hint: (lazarus) [TBuildManager.SetBuildTarget] Old=x86_64-linux--gtk2 New=x86_64-linux--gtk2 Changed: OS/CPU=True LCL=False
Hint: (lazarus) [TBuildManager.SetBuildTarget] Old=x86_64-linux--gtk2 New=x86_64-linux--gtk2 Changed: OS/CPU=True LCL=False
TProject.DoLoadStateFile Statefile not found: /build/ddrescueview-source-0.4.5/source/ddrescueview.compiled
Hint: (lazarus) Project needs building: No state file for Project
[FORMS.PP] ExceptionOccurred
  Sender=EThread
  Exception=Failed to create new thread
  Stack trace:
  $0000000000445286
  $00000000004456A1
  $000000000097AEE4
  $0000000000979048
  $0000000000A9C431
  $00000000004067D4
  $00000000004056C0
  $00000000004039DA
  $00000000004092ED
  $000000000040C1ED
Exception at 0000000000445286: EThread:
Failed to create new thread.</pre>

doublecmd
<pre>SetupCompilerFilename: using /nix/store/w30dapwjbw3ih7zbylxvwj4f7kac2fiw-fpc-3.2.2/bin/fpc
Hint: (lazarus) [TBuildManager.SetBuildTarget] Old=x86_64-linux--gtk2 New=x86_64-linux--qt5 Changed: OS/CPU=True LCL=True
Hint: (lazbuild) Compile package &quot;/build/source/components/chsdet/chsdet.lpk&quot;
Hint: (lazarus) Missing state file of chsdet 0.2.9: /build/source/components/chsdet/lib/x86_64-linux/chsdet.compiled
[FORMS.PP] ExceptionOccurred
  Sender=EThread
  Exception=Failed to create new thread
  Stack trace:
  $0000000000445286
  $00000000004456A1
  $000000000097AEE4  WORK,  line 1378 of exttools.pas
  $0000000000979048  EXECUTE,  line 947 of exttools.pas
  $000000000058D38D  COMPILEPACKAGE,  line 4560 of packagesystem.pas
  $0000000000404E61  COMPILEPACKAGE,  line 754 of lazbuild.lpr
  $0000000000403E63  BUILDPACKAGE,  line 538 of lazbuild.lpr
  $000000000040399F  BUILDFILE,  line 482 of lazbuild.lpr
  $00000000004092ED  RUN,  line 1525 of lazbuild.lpr
  $000000000040C1ED  main,  line 1934 of lazbuild.lpr
Exception at 0000000000445286: EThread:
Failed to create new thread.</pre>

lazpaint
<pre>Hint: (lazarus) Fallback output directory of LCL: /build/tmp.VGVBtDgZ0v/.lazarus/lib/units/x86_64-linux/gtk2
Hint: (lazarus) Missing state file of LCL 4.6: /build/tmp.VGVBtDgZ0v/.lazarus/lib/units/x86_64-linux/gtk2/lcl.compiled
[FORMS.PP] ExceptionOccurred
  Sender=EThread
  Exception=Failed to create new thread
  Stack trace:
  $0000000000445286
  $00000000004456A1
  $000000000097AEE4  WORK,  line 1378 of exttools.pas
  $0000000000979048  EXECUTE,  line 947 of exttools.pas
  $0000000000513D5A  EXECUTE,  line 946 of ideexterntoolintf.pas
  $000000000058C082  COMPILEREQUIREDPACKAGES,  line 4294 of packagesystem.pas
  $000000000058C4AE  COMPILEPACKAGE,  line 4370 of packagesystem.pas
  $0000000000404E61  COMPILEPACKAGE,  line 754 of lazbuild.lpr
  $0000000000403E63  BUILDPACKAGE,  line 538 of lazbuild.lpr
  $000000000040399F  BUILDFILE,  line 482 of lazbuild.lpr
  $00000000004092ED  RUN,  line 1525 of lazbuild.lpr
  $000000000040C1ED  main,  line 1934 of lazbuild.lpr
Exception at 0000000000445286: EThread:
Failed to create new thread.</pre>

pascube
<pre>Hint: (lazarus) Project needs building: No state file for Project
Hint: (lazarus) [RunTool] &quot;/nix/store/w30dapwjbw3ih7zbylxvwj4f7kac2fiw-fpc-3.2.2/bin/fpc&quot; &quot;-iWTOTP&quot; &quot;-Px86_64&quot;
Hint: (lazarus) [RunTool] &quot;/nix/store/w30dapwjbw3ih7zbylxvwj4f7kac2fiw-fpc-3.2.2/bin/fpc&quot; &quot;-va&quot; &quot;/build/tmp.dWhkIsipy7/.lazarus/compilertest.pas&quot; &quot;-Px86_64&quot;, WorkDir=&quot;/build/tmp.dWhkIsipy7/.lazarus/&quot;
Hint: [TPCTargetConfigCache.Update] has changed
[FORMS.PP] ExceptionOccurred
  Sender=EThread
  Exception=Failed to create new thread
  Stack trace:
  $0000000000445286
  $00000000004456A1
  $000000000097AEE4  WORK,  line 1378 of exttools.pas
  $0000000000979048  EXECUTE,  line 947 of exttools.pas
  $0000000000A9C431  COMPILE,  line 346 of compiler.pp
  $00000000004067D4  STARTBUILDING,  line 978 of lazbuild.lpr
  $00000000004056C0  BUILDPROJECT,  line 1055 of lazbuild.lpr
  $00000000004039DA  BUILDFILE,  line 487 of lazbuild.lpr
  $00000000004092ED  RUN,  line 1525 of lazbuild.lpr
  $000000000040C1ED  main,  line 1934 of lazbuild.lpr
Exception at 0000000000445286: EThread:
Failed to create new thread.</pre>

peazip
<pre>Hint: (lazarus) Fallback output directory of LCL: /build/.home/.lazarus/lib/units/x86_64-linux/qt6
Hint: (lazarus) Missing state file of LCL 4.6: /build/.home/.lazarus/lib/units/x86_64-linux/qt6/lcl.compiled
Hint: (lazarus) Missing state file of MetaDarkStyle 0.9: /build/source/peazip-sources/dev/metadarkstyle/lib/x86_64-linux/metadarkstyle.compiled
[FORMS.PP] ExceptionOccurred
  Sender=EThread
  Exception=Failed to create new thread
  Stack trace:
  $0000000000445286
  $00000000004456A1
  $000000000097AEE4
  $0000000000979048
  $0000000000513D5A
  $000000000058C082
  $0000000000405DF7
  $00000000004056C0
  $00000000004039DA
  $00000000004092ED
  $000000000040C1ED
Exception at 0000000000445286: EThread:
Failed to create new thread.</pre>

transgui
<pre>Hint: (lazarus) [TBuildManager.SetBuildTarget] Old=x86_64-linux--gtk2 New=x86_64-linux--gtk2 Changed: OS/CPU=True LCL=False
Hint: (lazarus) [TBuildManager.SetBuildTarget] Old=x86_64-linux--gtk2 New=x86_64-linux--gtk2 Changed: OS/CPU=True LCL=False
Hint: (lazarus) Missing state file of trcomp 1.0: /build/source/lib/x86_64-linux/trcomp.compiled
[FORMS.PP] ExceptionOccurred
  Sender=EThread
  Exception=Failed to create new thread
  Stack trace:
  $0000000000445286
  $00000000004456A1
  $000000000097AEE4
  $0000000000979048
  $0000000000513D5A
  $000000000058C082
  $0000000000405DF7
  $00000000004056C0
  $0000000000403A43
  $00000000004092ED
  $000000000040C1ED
Exception at 0000000000445286: EThread:
Failed to create new thread.</pre>
