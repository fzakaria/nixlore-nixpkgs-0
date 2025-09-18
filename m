From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu25: set as default for zulu
Date: Thu, 18 Sep 2025 01:57:34 +0000
Message-ID: <443523.c3305114414@nixpkgs.nixlore.dev>
In-Reply-To: <443523@nixpkgs.nixlore.dev>
References: <443523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443523#issuecomment-3305114414
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 443523`
Commit: `8b6410fce5b3bafe7619fddb86ad23011ec84f53`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- sweethome3d.application

---

Error logs: `aarch64-darwin`

sweethome3d.application
<pre>unpacking source archive /nix/store/9k2w3xz2jwzxslpv1hmwh24li91svqq2-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/w90z1kc6rb1fb948cmixfivnkd8kb1nx-build-xml.patch
patching file build.xml
applying patch /nix/store/4jgimkn3f6s49z70v4lblj8a6xz5y52l-config.patch
patching file &#x27;install/macosx/Sweet Home 3D/Contents/app/SweetHome3D.cfg&#x27;
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Failed to locateorg.apache.tools.ant.Main
ant.home: /nix/store/g33rkn14mm7xpm2jrrzwcvi92yxv0n29-ant-1.10.15/share/ant
Classpath: /nix/store/g33rkn14mm7xpm2jrrzwcvi92yxv0n29-ant-1.10.15/share/ant/lib/ant-launcher.jar
Launcher JAR: /nix/store/g33rkn14mm7xpm2jrrzwcvi92yxv0n29-ant-1.10.15/share/ant/lib/ant-launcher.jar
Launcher Directory: /nix/store/g33rkn14mm7xpm2jrrzwcvi92yxv0n29-ant-1.10.15/share/ant/lib</pre>
