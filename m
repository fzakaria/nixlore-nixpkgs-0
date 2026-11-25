From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: use upstream Vulkan layer names
Date: Wed, 25 Nov 2026 00:07:03 +0000
Message-ID: <592721.c7148159790@nixpkgs.nixlore.dev>
In-Reply-To: <592721@nixpkgs.nixlore.dev>
References: <592721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592721#issuecomment-7148159790
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592721`
Commit: `45cc51d3998df477cc675139e29221318fd8ef0d`

---
### `x86_64-linux`

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ❌ 1 package failed to build:

- goverlay

  ✅ 7 packages built:

- mangohud
- nero-umu
- mangojuice
- bottles-unwrapped
- nixpkgs-manual
- epic-games-launcher
- bottles

---

goverlay
<pre>Hint: (lazarus) normal output directory of package LazOpenGLContext 0.0.1 is not writable: &quot;/nix/store/4ymyp0n4xmkffp1q43zh8lmmz8dmij0m-lazarus-qt6-4.8-0/share/lazarus/components/opengl/lib/x86_64-linux/qt6/&quot;
Hint: (lazarus) Fallback output directory of LazOpenGLContext: /build/.home/.lazarus/lib/LazOpenGLContext/lib/x86_64-linux/qt6
Hint: (lazarus) Missing state file of LazOpenGLContext 0.0.1: /build/.home/.lazarus/lib/LazOpenGLContext/lib/x86_64-linux/qt6/lazopenglcontext.compiled
[FORMS.PP] ExceptionOccurred
  Sender=EThread
  Exception=Failed to create new thread
  Stack trace:
  $0000000000445286
  $00000000004456A1
  $000000000097AF64  WORK,  line 1378 of exttools.pas
  $00000000009790C8  EXECUTE,  line 947 of exttools.pas
  $0000000000513D5A  EXECUTE,  line 946 of ideexterntoolintf.pas
  $000000000058C082  COMPILEREQUIREDPACKAGES,  line 4294 of packagesystem.pas
  $0000000000405DF7  STARTBUILDING,  line 893 of lazbuild.lpr
  $0000000000405675  BUILDPROJECT,  line 1046 of lazbuild.lpr
  $00000000004039DA  BUILDFILE,  line 487 of lazbuild.lpr
  $00000000004092ED  RUN,  line 1525 of lazbuild.lpr
  $000000000040C1ED  main,  line 1934 of lazbuild.lpr
Exception at 0000000000445286: EThread:
Failed to create new thread.</pre>
