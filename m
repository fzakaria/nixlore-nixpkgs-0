From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] osmo-hlr: 1.9.4 -> 1.9.5
Date: Tue, 10 Nov 2026 16:43:26 +0000
Message-ID: <584964.c6773270745@nixpkgs.nixlore.dev>
In-Reply-To: <584964@nixpkgs.nixlore.dev>
References: <584964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584964#issuecomment-6773270745
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584964`
Commit: `857620c6b6c29d80c505519b6d16fa395faca44b`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- osmo-bts
- osmo-hnodeb

  ✅ 6 packages built:

- libosmoabis
- osmo-sgsn
- osmo-hlr
- osmo-mgw
- osmo-msc
- osmo-bsc

---

osmo-bts
<pre>  CC       rtp_abstract.o
rtp_abstract.c:23:10: fatal error: osmocom/trau/osmo_ortp.h: No such file or directory
   23 | #include &lt;osmocom/trau/osmo_ortp.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [Makefile:572: rtp_abstract.o] Error 1
make[4]: *** Waiting for unfinished jobs....
bts.c:45:10: fatal error: osmocom/trau/osmo_ortp.h: No such file or directory
   45 | #include &lt;osmocom/trau/osmo_ortp.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [Makefile:572: bts.o] Error 1
make[4]: Leaving directory &#x27;/build/source/src/common&#x27;
make[3]: *** [Makefile:459: all] Error 2
make[3]: Leaving directory &#x27;/build/source/src/common&#x27;
make[2]: *** [Makefile:398: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [Makefile:461: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:393: all] Error 2</pre>

osmo-hnodeb
<pre>      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[3]: *** [Makefile:531: llsk_audio.o] Error 1
make[3]: *** Waiting for unfinished jobs....
hnb.c:30:10: fatal error: osmocom/trau/osmo_ortp.h: No such file or directory
   30 | #include &lt;osmocom/trau/osmo_ortp.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[3]: *** [Makefile:531: hnb.o] Error 1
main.c:44:10: fatal error: osmocom/trau/osmo_ortp.h: No such file or directory
   44 | #include &lt;osmocom/trau/osmo_ortp.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[3]: *** [Makefile:531: main.o] Error 1
make[3]: Leaving directory &#x27;/build/source/src/osmo-hnodeb&#x27;
make[2]: *** [Makefile:395: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [Makefile:475: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:407: all] Error 2</pre>
