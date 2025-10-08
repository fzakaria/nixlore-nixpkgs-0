From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linphonePackages: update & refactor
Date: Wed, 08 Oct 2025 15:29:30 +0000
Message-ID: <444603.c3382114520@nixpkgs.nixlore.dev>
In-Reply-To: <444603@nixpkgs.nixlore.dev>
References: <444603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444603#issuecomment-3382114520
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444603`
Commit: `d999f683b7276af7c44fef6861db2a29b4c6f579`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- osmo-hnbgw

  :white_check_mark: 27 packages built:

- ilbc
- libosmoabis
- linphonePackages.bc-decaf
- linphonePackages.bc-ispell
- linphonePackages.bc-soci
- linphonePackages.bctoolbox
- linphonePackages.bcunit
- linphonePackages.belcard
- linphonePackages.belle-sip
- linphonePackages.belr
- linphonePackages.bzrtp
- linphonePackages.liblinphone
- linphonePackages.lime
- linphonePackages.linphone-desktop
- linphonePackages.mediastreamer2
- linphonePackages.msopenh264
- linphonePackages.ortp
- msilbc
- osmo-bsc
- osmo-bts
- osmo-hlr
- osmo-hnodeb
- osmo-mgw
- osmo-msc
- osmo-sgsn
- trx
- twinkle

---

Error logs: `x86_64-linux`

osmo-hnbgw
<pre>mgw_fsm.c:377:9: warning: &#x27;codecs_len&#x27; is deprecated: use ptmap[] and ptmap_len instead [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  377 |         mgw_info.codecs_len = 1;
      |         ^~~~~~~~
/nix/store/zry41ix6bgyzwi8i5n4xa9rikyim8g37-osmo-mgw-1.14.0/include/osmocom/mgcp_client/mgcp_client_fsm.h:35:22: note: declared here
   35 |         unsigned int codecs_len
      |                      ^~~~~~~~~~
hnbgw_cn.c:606:23: error: invalid use of undefined type &#x27;struct osmo_ss7_instance&#x27;
  606 |         local_pc = ss7-&gt;cfg.primary_pc;
      |                       ^~
hnbgw_cn.c:611:68: error: invalid use of undefined type &#x27;struct osmo_ss7_instance&#x27;
  611 |         gw-&gt;sccp.client = osmo_sccp_simple_client_on_ss7_id(gw, ss7-&gt;cfg.id, &quot;OsmoHNBGW&quot;,
      |                                                                    ^~
make[3]: *** [Makefile:517: hnbgw_cn.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: Leaving directory &#x27;/build/source/src/osmo-hnbgw&#x27;
make[2]: *** [Makefile:395: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [Makefile:467: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:399: all] Error 2</pre>
