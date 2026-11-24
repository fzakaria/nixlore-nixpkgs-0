From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cimg: 3.7.6 -> 4.0.8
Date: Tue, 24 Nov 2026 22:24:04 +0000
Message-ID: <538292.c7146182940@nixpkgs.nixlore.dev>
In-Reply-To: <538292@nixpkgs.nixlore.dev>
References: <538292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538292#issuecomment-7146182940
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538292 --additional-package cimg.tests`
Commit: `9dfb98c42e16f462b4dd0ca12a5beab417ba679b`

---
### `x86_64-linux`

  ❌ 10 packages failed to build:

- ansel
- gmic (cimg.tests.gmic)
- gmic-qt (cimg.tests.gmic-qt)
- gimpPlugins.gmic
- gimp-with-plugins
- openroad
- darktable
- photoview
- photoprism
- librelane

  ✅ 5 packages built:

- cimg
- imgcat
- linuxdeploy
- linuxdeploy-plugin-qt
- phash

---

gmic
<pre>/build/source/src/gmic_cli.cpp:67:64: warning: format &#x27;%s&#x27; expects argument of type &#x27;char*&#x27;, but argument 5 has type &#x27;const char* (*)()&#x27; [-Wformat=]
   66 |   std::fprintf(cimg::output(),
      |   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |               |
      |               const char* (*)()
   67 |                &quot;\n\n%s[gmic] G&#x27;MIC encountered a %sfatal error%s%s. &quot;
      |                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
      |                                                                |
      |                                                                char*
   68 |                &quot;Please submit a bug report, at: %shttps://github.com/GreycLab/gmic/issues%s\n\n&quot;,
      |                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                cimg::t_red,cimg::t_bold,cimg::t_normal,cimg::t_red,
      |                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                cimg::t_bold,cimg::t_normal);
      |                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/src/gmic_cli.cpp:67:66: warning: format &#x27;%s&#x27; expects argument of type &#x27;char*&#x27;, but argument 6 has type &#x27;const char* (*)()&#x27; [-Wformat=]
   66 |   std::fprintf(cimg::output(),
      |   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |               |
      |               const char* (*)()</pre>
