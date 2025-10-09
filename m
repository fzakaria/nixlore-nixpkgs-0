From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sofia_sip: Enable tests, adopt, modernise
Date: Thu, 09 Oct 2025 20:37:26 +0000
Message-ID: <450301.c3387418774@nixpkgs.nixlore.dev>
In-Reply-To: <450301@nixpkgs.nixlore.dev>
References: <450301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450301#issuecomment-3387418774
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450301`
Commit: [`7469f463da761ab0e20d4a4eabdca4bd4f86f7ef`](https://github.com/NixOS/nixpkgs/commit/7469f463da761ab0e20d4a4eabdca4bd4f86f7ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7469f463da761ab0e20d4a4eabdca4bd4f86f7ef..pull/450301/head))
Merge: [`f6a9f3567fb3b57fd42c0d381c8c1ea823e743ba`](https://github.com/NixOS/nixpkgs/commit/f6a9f3567fb3b57fd42c0d381c8c1ea823e743ba)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18388137852

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- calls
- calls.devdoc

  :white_check_mark: 8 packages built:

- freeswitch
- janus-gateway
- janus-gateway.dev
- janus-gateway.doc
- janus-gateway.man
- osmo-sip-connector
- sofia_sip
- ustreamer

---

Error logs: `x86_64-linux`

calls
<pre>[460/475] Linking target plugins/provider/tests/sip
[461/475] Linking target plugins/provider/tests/srtp
[462/475] Linking target plugins/provider/tests/sdp-crypto
[463/475] Linking target tests/emergency-call-types
[464/475] Linking target tests/util
[465/475] Linking target tests/services/calls-dbus-server
[466/475] Linking target tests/manager
[467/475] Linking target tests/plugins
[468/475] Linking target tests/settings
[469/475] Linking target tests/ui-call
[470/475] Linking target tests/ringer
[471/475] Linking target tests/dbus
[472/475] Linking target tests/contacts
[473/475] Linking target doc/libcalls-doc.so
[474/475] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[475/475] Linking target tests/application
buildPhase completed in 2 minutes 15 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
bwrap: setting up uid map: Permission denied</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- calls
- calls.devdoc

  :white_check_mark: 8 packages built:

- freeswitch
- janus-gateway
- janus-gateway.dev
- janus-gateway.doc
- janus-gateway.man
- osmo-sip-connector
- sofia_sip
- ustreamer

---

Error logs: `aarch64-linux`

calls
<pre>[460/475] Linking target plugins/provider/tests/sip
[461/475] Linking target plugins/provider/tests/srtp
[462/475] Linking target tests/emergency-call-types
[463/475] Linking target plugins/provider/tests/sdp-crypto
[464/475] Linking target tests/manager
[465/475] Linking target tests/util
[466/475] Linking target tests/services/calls-dbus-server
[467/475] Linking target tests/plugins
[468/475] Linking target tests/settings
[469/475] Linking target tests/ui-call
[470/475] Linking target tests/dbus
[471/475] Linking target tests/ringer
[472/475] Linking target tests/contacts
[473/475] Linking target doc/libcalls-doc.so
[474/475] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[475/475] Linking target tests/application
buildPhase completed in 1 minutes 34 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
bwrap: setting up uid map: Permission denied</pre>
