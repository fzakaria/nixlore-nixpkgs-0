From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phonon: disable unstable experimental API
Date: Sat, 11 Apr 2026 03:02:43 +0000
Message-ID: <508812.c4228009628@nixpkgs.nixlore.dev>
In-Reply-To: <508812@nixpkgs.nixlore.dev>
References: <508812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508812#issuecomment-4228009628
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 508812`
Commit: `e5bcce33a0252c65db83e3f27bc5eece00f5c7f6`

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- calligraplan
- labplot
- libsForQt5.frameworkintegration (plasma5Packages.frameworkintegration)
- libsForQt5.frameworkintegration.bin (plasma5Packages.frameworkintegration.bin)
- libsForQt5.frameworkintegration.dev (plasma5Packages.frameworkintegration.dev)

  :white_check_mark: 32 packages built:

- kronometer
- libsForQt5.kactivities (plasma5Packages.kactivities)
- libsForQt5.kactivities.bin (plasma5Packages.kactivities.bin)
- libsForQt5.kactivities.dev (plasma5Packages.kactivities.dev)
- libsForQt5.kcmutils (plasma5Packages.kcmutils)
- libsForQt5.kcmutils.dev (plasma5Packages.kcmutils.dev)
- libsForQt5.kdeclarative (plasma5Packages.kdeclarative)
- libsForQt5.kdeclarative.bin (plasma5Packages.kdeclarative.bin)
- libsForQt5.kdeclarative.dev (plasma5Packages.kdeclarative.dev)
- libsForQt5.kdesignerplugin (plasma5Packages.kdesignerplugin)
- libsForQt5.kdesignerplugin.bin (plasma5Packages.kdesignerplugin.bin)
- libsForQt5.kdesignerplugin.dev (plasma5Packages.kdesignerplugin.dev)
- libsForQt5.kinit (plasma5Packages.kinit)
- libsForQt5.kinit.dev (plasma5Packages.kinit.dev)
- libsForQt5.kio (plasma5Packages.kio)
- libsForQt5.kio.dev (plasma5Packages.kio.dev)
- libsForQt5.knewstuff (plasma5Packages.knewstuff)
- libsForQt5.knewstuff.bin (plasma5Packages.knewstuff.bin)
- libsForQt5.knewstuff.dev (plasma5Packages.knewstuff.dev)
- libsForQt5.knotifications (plasma5Packages.knotifications)
- libsForQt5.knotifications.bin (plasma5Packages.knotifications.bin)
- libsForQt5.knotifications.dev (plasma5Packages.knotifications.dev)
- libsForQt5.knotifyconfig (plasma5Packages.knotifyconfig)
- libsForQt5.knotifyconfig.dev (plasma5Packages.knotifyconfig.dev)
- libsForQt5.kparts (plasma5Packages.kparts)
- libsForQt5.kparts.bin (plasma5Packages.kparts.bin)
- libsForQt5.kparts.dev (plasma5Packages.kparts.dev)
- libsForQt5.kwallet (plasma5Packages.kwallet)
- libsForQt5.kwallet.bin (plasma5Packages.kwallet.bin)
- libsForQt5.kwallet.dev (plasma5Packages.kwallet.dev)
- libsForQt5.phonon (plasma5Packages.phonon)
- libsForQt5.phonon.dev (plasma5Packages.phonon.dev)

---

Error logs: `aarch64-darwin`

calligraplan
<pre>   91 |         DateTimeInterval i = *this;
      |                              ^
2 warnings generated.
In file included from /nix/var/nix/builds/nix-59381-3272273113/source/src/libs/models/kpttaskcompletedelegate.cpp:23:
In file included from /nix/var/nix/builds/nix-59381-3272273113/source/src/libs/models/kptnodeitemmodel.h:26:
In file included from /nix/var/nix/builds/nix-59381-3272273113/source/src/libs/kernel/kptschedule.h:27:
/nix/var/nix/builds/nix-59381-3272273113/source/src/libs/kernel/kptcalendar.h:70:23: warning: definition of implicit copy constructor for &#x27;DateTimeInterval&#x27; is deprecated because it has a user-provided copy assignment operator [-Wdeprecated-copy-with-user-provided-copy]
   70 |     DateTimeInterval &amp;operator=(const DateTimeInterval &amp;other) {
      |                       ^
/nix/var/nix/builds/nix-59381-3272273113/source/src/libs/kernel/kptcalendar.h:91:30: note: in implicit copy constructor for &#x27;KPlato::DateTimeInterval&#x27; first required here
   91 |         DateTimeInterval i = *this;
      |                              ^
1 warning generated.
1 warning generated.
1 warning generated.
1 warning generated.
10 warnings generated.
[ 47%] Linking CXX shared library libplanmodels.dylib
[ 47%] Built target planmodels
make: *** [Makefile:136: all] Error 2</pre>

labplot
<pre>CMake Warning (dev) at /nix/store/p3fsysv6qd1md3775vckkis75ln1kwlv-extra-cmake-modules-5.116.0/share/ECM/modules/ECMInstallIcons.cmake:266 (install):
  Policy CMP0177 is not set: install() DESTINATION paths are normalized.  Run
  &quot;cmake --help-policy CMP0177&quot; for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
Call Stack (most recent call first):
  icons/CMakeLists.txt:1 (ecm_install_icons)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found SharedMimeInfo: /nix/store/qfvjgq14dxmln7fiz19408splh25ggmn-shared-mime-info-2.4/bin/update-mime-database (found version &quot;2.4&quot;)
CMake Error at src/3rdparty/kdmactouchbar/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

libsForQt5.frameworkintegration
<pre>-- Installing: /nix/store/ghg08qr4svk0r38mp3n3kgibf0i99x9n-frameworkintegration-5.116.0-bin/share/knotifications5/plasma_workspace.notifyrc
Running phase: qtOwnPathsHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtOwnPathsHook&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
wrapping Qt applications in /nix/store/ghg08qr4svk0r38mp3n3kgibf0i99x9n-frameworkintegration-5.116.0-bin/bin /nix/store/ghg08qr4svk0r38mp3n3kgibf0i99x9n-frameworkintegration-5.116.0-bin/sbin /nix/store/ghg08qr4svk0r38mp3n3kgibf0i99x9n-frameworkintegration-5.116.0-bin/libexec /nix/store/ghg08qr4svk0r38mp3n3kgibf0i99x9n-frameworkintegration-5.116.0-bin/Applications
checking for references to /nix/var/nix/builds/nix-59381-3272273111/ in /nix/store/ghg08qr4svk0r38mp3n3kgibf0i99x9n-frameworkintegration-5.116.0-bin...
patching script interpreter paths in /nix/store/ghg08qr4svk0r38mp3n3kgibf0i99x9n-frameworkintegration-5.116.0-bin
stripping (with command strip and flags -S) in  /nix/store/ghg08qr4svk0r38mp3n3kgibf0i99x9n-frameworkintegration-5.116.0-bin/lib
wrapping Qt applications in /nix/store/czgwd6hamarbybvmik26dcgdj731cjx1-frameworkintegration-5.116.0-dev/bin /nix/store/czgwd6hamarbybvmik26dcgdj731cjx1-frameworkintegration-5.116.0-dev/sbin /nix/store/czgwd6hamarbybvmik26dcgdj731cjx1-frameworkintegration-5.116.0-dev/libexec /nix/store/czgwd6hamarbybvmik26dcgdj731cjx1-frameworkintegration-5.116.0-dev/Applications
checking for references to /nix/var/nix/builds/nix-59381-3272273111/ in /nix/store/czgwd6hamarbybvmik26dcgdj731cjx1-frameworkintegration-5.116.0-dev...
patching script interpreter paths in /nix/store/czgwd6hamarbybvmik26dcgdj731cjx1-frameworkintegration-5.116.0-dev
stripping (with command strip and flags -S) in  /nix/store/czgwd6hamarbybvmik26dcgdj731cjx1-frameworkintegration-5.116.0-dev/lib
wrapping Qt applications in /nix/store/crbwz9c07zvj186881pxlpvriaw6jx62-frameworkintegration-5.116.0/bin /nix/store/crbwz9c07zvj186881pxlpvriaw6jx62-frameworkintegration-5.116.0/sbin /nix/store/crbwz9c07zvj186881pxlpvriaw6jx62-frameworkintegration-5.116.0/libexec /nix/store/crbwz9c07zvj186881pxlpvriaw6jx62-frameworkintegration-5.116.0/Applications
wrapping /nix/store/crbwz9c07zvj186881pxlpvriaw6jx62-frameworkintegration-5.116.0/libexec/kf5/kpackagehandlers/knshandler.app/Contents/MacOS/knshandler
checking for references to /nix/var/nix/builds/nix-59381-3272273111/ in /nix/store/crbwz9c07zvj186881pxlpvriaw6jx62-frameworkintegration-5.116.0...
patching script interpreter paths in /nix/store/crbwz9c07zvj186881pxlpvriaw6jx62-frameworkintegration-5.116.0
stripping (with command strip and flags -S) in  /nix/store/crbwz9c07zvj186881pxlpvriaw6jx62-frameworkintegration-5.116.0/lib /nix/store/crbwz9c07zvj186881pxlpvriaw6jx62-frameworkintegration-5.116.0/libexec
Running phase: postPatchMkspecs
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;postPatchMkspecs&quot; }</pre>
