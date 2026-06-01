From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] gmobile: 0.7.0 -> 0.7.1, fix `LIBEXECDIR` being exported in public header
Date: Mon, 01 Jun 2026 16:41:30 +0000
Message-ID: <526766.c4594605674@nixpkgs.nixlore.dev>
In-Reply-To: <526766@nixpkgs.nixlore.dev>
References: <526766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526766#issuecomment-4594605674
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526766`
Commit: [`1f3725c857aa7d24c4c9855185002d398ae70384`](https://github.com/NixOS/nixpkgs/commit/1f3725c857aa7d24c4c9855185002d398ae70384) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f3725c857aa7d24c4c9855185002d398ae70384..pull/526766/head))
Merge: [`371500b5ce7a96bbb6ae4ca6f659a462bbccbdc0`](https://github.com/NixOS/nixpkgs/commit/371500b5ce7a96bbb6ae4ca6f659a462bbccbdc0)

Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/26767638934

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
[469/483] Linking target plugins/provider/tests/media
[470/483] Linking target plugins/provider/tests/sdp-crypto
[471/483] Linking target tests/emergency-call-types
[472/483] Linking target tests/manager
[473/483] Linking target tests/services/calls-dbus-server
[474/483] Linking target tests/util
[475/483] Linking target tests/plugins
[476/483] Linking target tests/settings
[477/483] Linking target tests/ui-call
[478/483] Linking target tests/ringer
[479/483] Linking target tests/contacts
[480/483] Linking target tests/dbus
[481/483] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[482/483] Linking target doc/libcalls-doc.so
[483/483] Linking target tests/application
buildPhase completed in 4 minutes 20 seconds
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
<pre>[468/483] Linking target plugins/provider/tests/media
[469/483] Linking target plugins/provider/tests/srtp
[470/483] Linking target tests/emergency-call-types
[471/483] Linking target plugins/provider/tests/sdp-crypto
[472/483] Linking target tests/util
[473/483] Linking target tests/services/calls-dbus-server
[474/483] Linking target tests/manager
[475/483] Linking target tests/plugins
[476/483] Linking target tests/ui-call
[477/483] Linking target tests/settings
[478/483] Linking target tests/contacts
[479/483] Linking target tests/ringer
[480/483] Linking target tests/dbus
[481/483] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[482/483] Linking target doc/libcalls-doc.so
[483/483] Linking target tests/application
buildPhase completed in 3 minutes 18 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
bwrap: setting up uid map: Permission denied</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
