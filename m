From: "grimmauld-bot" <grimmauld-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libopenglrecorder: fix for CMake v4
Date: Fri, 10 Oct 2025 09:50:33 +0000
Message-ID: <449888.c3389130190@nixpkgs.nixlore.dev>
In-Reply-To: <449888@nixpkgs.nixlore.dev>
References: <449888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449888#issuecomment-3389130190
X-GitHub-Login: grimmauld-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 449888`
Commit: `b28ea04f81c67361c4d253880ac8742fa5144765`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- superTuxKart

  :white_check_mark: 1 package built:

- libopenglrecorder

---

Error logs: `aarch64-linux`

superTuxKart
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
xargs: warning: options --max-args and -L are mutually exclusive, ignoring previous --max-args value
xargs: warning: options --max-lines and --replace/-I/-i are mutually exclusive, ignoring previous --max-lines value
substituteStream() in derivation supertuxkart-1.4: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;CMakeLists.txt&#x27;)
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/xkf154zsx1b2gmv5sz69yv7chp43341y-supertuxkart-1.4/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/xkf154zsx1b2gmv5sz69yv7chp43341y-supertuxkart-1.4/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/xkf154zsx1b2gmv5sz69yv7chp43341y-supertuxkart-1.4/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/xkf154zsx1b2gmv5sz69yv7chp43341y-supertuxkart-1.4/share/doc/SuperTuxKart -DCMAKE_INSTALL_INFODIR=/nix/store/xkf154zsx1b2gmv5sz69yv7chp43341y-supertuxkart-1.4/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/xkf154zsx1b2gmv5sz69yv7chp43341y-supertuxkart-1.4/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/xkf154zsx1b2gmv5sz69yv7chp43341y-supertuxkart-1.4/include -DCMAKE_INSTALL_SBINDIR=/nix/store/xkf154zsx1b2gmv5sz69yv7chp43341y-supertuxkart-1.4/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/xkf154zsx1b2gmv5sz69yv7chp43341y-supertuxkart-1.4/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/xkf154zsx1b2gmv5sz69yv7chp43341y-supertuxkart-1.4/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/xkf154zsx1b2gmv5sz69yv7chp43341y-supertuxkart-1.4 -DBUILD_RECORDER=ON -DUSE_SYSTEM_ANGELSCRIPT=ON -DCHECK_ASSETS=OFF -DUSE_SYSTEM_WIIUSE=ON -DOpenGL_GL_PREFERENCE=GLVND
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>
