From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmobile: 0.7.0 -> 0.7.1, fix `LIBEXECDIR` being exported in public header
Date: Wed, 20 May 2026 21:36:57 +0000
Message-ID: <522361.c4502847113@nixpkgs.nixlore.dev>
In-Reply-To: <522361@nixpkgs.nixlore.dev>
References: <522361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522361#issuecomment-4502847113
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522361`
Commit: [`d625fcd75c370eb5ab85cf96d14238673310b107`](https://github.com/NixOS/nixpkgs/commit/d625fcd75c370eb5ab85cf96d14238673310b107) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d625fcd75c370eb5ab85cf96d14238673310b107..pull/522361/head))
Merge: [`1c9f26fd0346723510582c4a5e6608db8cdbd6e4`](https://github.com/NixOS/nixpkgs/commit/1c9f26fd0346723510582c4a5e6608db8cdbd6e4)

Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/26190762829

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- chatty

  :x: 2 packages failed to build:

- calls
- calls.devdoc

  :white_check_mark: 15 packages built:

- feedbackd
- feedbackd-device-themes
- feedbackd.dev
- feedbackd.devdoc
- gmobile
- gnome-control-center
- gnome-control-center.debug
- highscore
- highscore-unwrapped
- megapixels
- phoc
- phosh
- phosh-mobile-settings
- squeekboard
- stevia

---

Error logs: `x86_64-linux`

calls
<pre>[468/483] Linking target plugins/provider/tests/sip
[469/483] Linking target plugins/provider/tests/srtp
[470/483] Linking target plugins/provider/tests/sdp-crypto
[471/483] Linking target tests/emergency-call-types
[472/483] Linking target tests/services/calls-dbus-server
[473/483] Linking target tests/util
[474/483] Linking target tests/manager
[475/483] Linking target tests/plugins
[476/483] Linking target tests/ui-call
[477/483] Linking target tests/ringer
[478/483] Linking target tests/settings
[479/483] Linking target tests/contacts
[480/483] Linking target tests/dbus
[481/483] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[482/483] Linking target doc/libcalls-doc.so
[483/483] Linking target tests/application
buildPhase completed in 4 minutes 50 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
bwrap: setting up uid map: Permission denied</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- chatty

  :x: 2 packages failed to build:

- calls
- calls.devdoc

  :white_check_mark: 15 packages built:

- feedbackd
- feedbackd-device-themes
- feedbackd.dev
- feedbackd.devdoc
- gmobile
- gnome-control-center
- gnome-control-center.debug
- highscore
- highscore-unwrapped
- megapixels
- phoc
- phosh
- phosh-mobile-settings
- squeekboard
- stevia

---

Error logs: `aarch64-linux`

calls
<pre>[468/483] Linking target plugins/provider/tests/sip
[469/483] Linking target tests/emergency-call-types
[470/483] Linking target plugins/provider/tests/srtp
[471/483] Linking target plugins/provider/tests/sdp-crypto
[472/483] Linking target tests/services/calls-dbus-server
[473/483] Linking target tests/util
[474/483] Linking target tests/manager
[475/483] Linking target tests/plugins
[476/483] Linking target tests/ui-call
[477/483] Linking target tests/settings
[478/483] Linking target tests/dbus
[479/483] Linking target tests/ringer
[480/483] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[481/483] Linking target doc/libcalls-doc.so
[482/483] Linking target tests/contacts
[483/483] Linking target tests/application
buildPhase completed in 3 minutes 46 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
bwrap: setting up uid map: Permission denied</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
