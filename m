From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: 4.4.1 -> 4.4.5
Date: Tue, 09 Jun 2026 09:20:24 +0000
Message-ID: <529620.c4658307531@nixpkgs.nixlore.dev>
In-Reply-To: <529620@nixpkgs.nixlore.dev>
References: <529620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529620#issuecomment-4658307531
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529620`
Commit: [`2e8f6f5eab0e64ad837a3cfcad4bff4599ffb5f9`](https://github.com/NixOS/nixpkgs/commit/2e8f6f5eab0e64ad837a3cfcad4bff4599ffb5f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2e8f6f5eab0e64ad837a3cfcad4bff4599ffb5f9..pull/529620/head))
Merge: [`35a212fff5b22d118a9ebd39b08ad4eb40eebd52`](https://github.com/NixOS/nixpkgs/commit/35a212fff5b22d118a9ebd39b08ad4eb40eebd52)

Logs: https://github.com/hmenke/nixpkgs-review-gha/actions/runs/27190507609

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- domoticz

  :white_check_mark: 32 packages built:

- ardour
- ardour_8
- bellepoule
- chickenPackages_5.chickenEggs.mosquitto
- clive
- collectd
- driftnet
- ebusd
- guacamole-server
- guile-mqtt
- janus-gateway
- janus-gateway.dev
- janus-gateway.doc
- janus-gateway.man
- kismet
- libwebsockets
- libwebsockets.dev
- mosquitto
- mosquitto.dev
- mosquitto.lib
- owntone
- owntracks-recorder
- seadrive-fuse
- seadrive-gui
- seafile-client
- seafile-shared
- shairport-sync
- shairport-sync-airplay2
- ttyd
- ttyd.man
- ustreamer
- vhs

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- domoticz

  :white_check_mark: 31 packages built:

- ardour
- ardour_8
- bellepoule
- chickenPackages_5.chickenEggs.mosquitto
- clive
- collectd
- driftnet
- ebusd
- guile-mqtt
- janus-gateway
- janus-gateway.dev
- janus-gateway.doc
- janus-gateway.man
- kismet
- libwebsockets
- libwebsockets.dev
- mosquitto
- mosquitto.dev
- mosquitto.lib
- owntone
- owntracks-recorder
- seadrive-fuse
- seadrive-gui
- seafile-client
- seafile-shared
- shairport-sync
- shairport-sync-airplay2
- ttyd
- ttyd.man
- ustreamer
- vhs

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- driftnet

  :white_check_mark: 11 packages built:

- chickenPackages_5.chickenEggs.mosquitto
- clive
- guile-mqtt
- libwebsockets
- libwebsockets.dev
- mosquitto
- mosquitto.dev
- mosquitto.lib
- ttyd
- ttyd.man
- vhs

---

Error logs: `x86_64-darwin`

driftnet
<pre>  327 |   #define PCAP_DEPRECATED(msg)  __attribute__((deprecated(msg)))
      |                                                ^
1 warning generated.
  AR       libnetwork.a
make[2]: Leaving directory &#x27;/nix/build/nix-6493-2991992168/source/src/network&#x27;
Making all in media
make[2]: Entering directory &#x27;/nix/build/nix-6493-2991992168/source/src/media&#x27;
  CC       image.o
  CC       audio.o
  CC       media.o
image.c:18:10: fatal error: &#x27;byteswap.h&#x27; file not found
   18 | #include &lt;byteswap.h&gt;
      |          ^~~~~~~~~~~~
1 error generated.
make[2]: *** [Makefile:641: image.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory &#x27;/nix/build/nix-6493-2991992168/source/src/media&#x27;
make[1]: *** [Makefile:463: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-6493-2991992168/source/src&#x27;
make: *** [Makefile:435: all-recursive] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- driftnet

  :white_check_mark: 11 packages built:

- chickenPackages_5.chickenEggs.mosquitto
- clive
- guile-mqtt
- libwebsockets
- libwebsockets.dev
- mosquitto
- mosquitto.dev
- mosquitto.lib
- ttyd
- ttyd.man
- vhs

---

Error logs: `aarch64-darwin`

driftnet
<pre>  327 |   #define PCAP_DEPRECATED(msg)  __attribute__((deprecated(msg)))
      |                                                ^
1 warning generated.
  AR       libnetwork.a
make[2]: Leaving directory &#x27;/nix/build/nix-4968-3895079970/source/src/network&#x27;
Making all in media
make[2]: Entering directory &#x27;/nix/build/nix-4968-3895079970/source/src/media&#x27;
  CC       media.o
  CC       image.o
  CC       audio.o
image.c:18:10: fatal error: &#x27;byteswap.h&#x27; file not found
   18 | #include &lt;byteswap.h&gt;
      |          ^~~~~~~~~~~~
1 error generated.
make[2]: *** [Makefile:641: image.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory &#x27;/nix/build/nix-4968-3895079970/source/src/media&#x27;
make[1]: *** [Makefile:463: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-4968-3895079970/source/src&#x27;
make: *** [Makefile:435: all-recursive] Error 1</pre>
