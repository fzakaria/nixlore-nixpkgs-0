From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cimg: 3.7.6 -> 4.0.8
Date: Tue, 24 Nov 2026 22:04:04 +0000
Message-ID: <538292.c7145758050@nixpkgs.nixlore.dev>
In-Reply-To: <538292@nixpkgs.nixlore.dev>
References: <538292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538292#issuecomment-7145758050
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

- gmic (cimg.tests.gmic)
- ansel
- gmic-qt (cimg.tests.gmic-qt)
- gimpPlugins.gmic
- gimp-with-plugins
- openroad
- photoview
- darktable
- librelane
- photoprism

  ✅ 5 packages built:

- cimg
- imgcat
- linuxdeploy
- linuxdeploy-plugin-qt
- phash

---

gmic
<pre>      |                     const char* (*)()                char*
  253 |                      cimg::t_red,cimg::t_bold,
      |                      ~~~~~~~~~~~~~~~~~~~~~~~~~
  254 |                      e.what(),cimg::t_normal);
      |                      ~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/src/gmic_cli.cpp:258:57: warning: format &#x27;%s&#x27; expects argument of type &#x27;char*&#x27;, but argument 3 has type &#x27;const char* (*)()&#x27; [-Wformat=]
  258 |         std::fprintf(cimg::output(),&quot;\n[gmic] Command &#x27;%s%s%s&#x27; has the following description: \n&quot;,
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                     |                                   |
      |                     const char* (*)()                   char*
  259 |                      cimg::t_red,e.command(),cimg::t_normal);
      |                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/src/gmic_cli.cpp:258:61: warning: format &#x27;%s&#x27; expects argument of type &#x27;char*&#x27;, but argument 5 has type &#x27;const char* (*)()&#x27; [-Wformat=]
  258 |         std::fprintf(cimg::output(),&quot;\n[gmic] Command &#x27;%s%s%s&#x27; has the following description: \n&quot;,
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                     |                                       |
      |                     const char* (*)()                       char*
  259 |                      cimg::t_red,e.command(),cimg::t_normal);
      |                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ninja: build stopped: subcommand failed.</pre>
