From: "bentenjamin" <bentenjamin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goverlay: 1.7.4 -> 1.7.5
Date: Wed, 04 Mar 2026 18:38:05 +0000
Message-ID: <496510.c3999416308@nixpkgs.nixlore.dev>
In-Reply-To: <496510@nixpkgs.nixlore.dev>
References: <496510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496510#issuecomment-3999416308
X-GitHub-Login: bentenjamin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496510`
Commit: `08cc5ee0c4f5f7f42e4b0cfd2a0ae2905db16b6d`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- goverlay
- goverlay.man

---

Error logs: `x86_64-linux`

goverlay
<pre>Hint: (lazarus) normal output directory of package LazOpenGLContext 0.0.1 is not writable: &quot;/nix/store/hkilbq9bb039yzq6s3wm2bbki7rmrjn1-lazarus-qt6-4.4-0/share/lazarus/components/opengl/lib/x86_64-linux/qt6/&quot;
Hint: (lazarus) Fallback output directory of LazOpenGLContext: /build/tmp.4KW930rE04/.lazarus/lib/LazOpenGLContext/lib/x86_64-linux/qt6
Hint: (lazarus) Missing state file of LazOpenGLContext 0.0.1: /build/tmp.4KW930rE04/.lazarus/lib/LazOpenGLContext/lib/x86_64-linux/qt6/lazopenglcontext.compiled
[FORMS.PP] ExceptionOccurred
  Sender=EThread
  Exception=Failed to create new thread
  Stack trace:
  $0000000000445286
  $00000000004456A1
  $000000000097A874  WORK,  line 1378 of exttools.pas
  $00000000009789D8  EXECUTE,  line 947 of exttools.pas
  $0000000000513CFA  EXECUTE,  line 946 of ideexterntoolintf.pas
  $000000000058C022  COMPILEREQUIREDPACKAGES,  line 4294 of packagesystem.pas
  $0000000000405DF7  STARTBUILDING,  line 893 of lazbuild.lpr
  $0000000000405675  BUILDPROJECT,  line 1046 of lazbuild.lpr
  $00000000004039DA  BUILDFILE,  line 487 of lazbuild.lpr
  $00000000004092ED  RUN,  line 1525 of lazbuild.lpr
  $000000000040C1ED  main,  line 1934 of lazbuild.lpr
Exception at 0000000000445286: EThread:
Failed to create new thread.</pre>
