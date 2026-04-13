From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feedbackd: 0.8.5 -> 0.8.9
Date: Mon, 13 Apr 2026 13:32:02 +0000
Message-ID: <505842.c4236758824@nixpkgs.nixlore.dev>
In-Reply-To: <505842@nixpkgs.nixlore.dev>
References: <505842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505842#issuecomment-4236758824
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505842`
Commit: [`05a6c926b7a709090520857484523f86d36b745a`](https://github.com/NixOS/nixpkgs/commit/05a6c926b7a709090520857484523f86d36b745a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/05a6c926b7a709090520857484523f86d36b745a..pull/505842/head))
Merge: [`980c7551ab23c74a46ccda89bcc5a6e51b865bea`](https://github.com/NixOS/nixpkgs/commit/980c7551ab23c74a46ccda89bcc5a6e51b865bea)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/24345600045

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- chatty

  :x: 2 packages failed to build:

- calls
- calls.devdoc

  :white_check_mark: 11 packages built:

- feedbackd
- feedbackd-device-themes
- feedbackd.dev
- feedbackd.devdoc
- highscore
- highscore-unwrapped
- megapixels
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
[477/483] Linking target tests/settings
[478/483] Linking target tests/contacts
[479/483] Linking target tests/dbus
[480/483] Linking target tests/ringer
[481/483] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[482/483] Linking target tests/application
[483/483] Linking target doc/libcalls-doc.so
buildPhase completed in 3 minutes 52 seconds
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

  :white_check_mark: 11 packages built:

- feedbackd
- feedbackd-device-themes
- feedbackd.dev
- feedbackd.devdoc
- highscore
- highscore-unwrapped
- megapixels
- phosh
- phosh-mobile-settings
- squeekboard
- stevia

---

Error logs: `aarch64-linux`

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
[477/483] Linking target tests/settings
[478/483] Linking target tests/ringer
[479/483] Linking target tests/dbus
[480/483] Linking target tests/contacts
[481/483] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[482/483] Linking target doc/libcalls-doc.so
[483/483] Linking target tests/application
buildPhase completed in 3 minutes 10 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
bwrap: setting up uid map: Permission denied</pre>
