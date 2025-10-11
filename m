From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linphonePackages.{linphone-desktop,linphone-sdk}: update
Date: Sat, 11 Oct 2025 14:35:08 +0000
Message-ID: <450989.c3393386288@nixpkgs.nixlore.dev>
In-Reply-To: <450989@nixpkgs.nixlore.dev>
References: <450989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450989#issuecomment-3393386288
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 450989`
Commit: `b35ed9faafcf45a89782ff405a7ccd4ec124e2fd`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- osmo-hnbgw

  :white_check_mark: 22 packages built:

- libosmoabis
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

---

Error logs: `x86_64-linux`

osmo-hnbgw
<pre>      |         ^~~~~~~~
/nix/store/9iizqq3iv4mvcw43pky93fx849v80nhb-osmo-mgw-1.14.0/include/osmocom/mgcp_client/mgcp_client_fsm.h:35:22: note: declared here
   35 |         unsigned int codecs_len
      |                      ^~~~~~~~~~
make[3]: *** [Makefile:517: hnbgw_cn.o] Error 1
make[3]: *** Waiting for unfinished jobs....
hnbgw_rua.c: In function &#x27;rua_to_scu&#x27;:
hnbgw_rua.c:283:25: warning: &#x27;ranap_cn_rx_co_decode&#x27; is deprecated: Use ranap_cn_rx_co_decode2() instead, the first arg is not used [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  283 |                         rc = ranap_cn_rx_co_decode(map, message, msgb_l2(prim-&gt;oph.msg), msgb_l2len(prim-&gt;oph.msg));
      |                         ^~
In file included from hnbgw_rua.c:46:
/nix/store/ca6fdbgcnb1vkjvs7d91fx6nr3izm1la-osmo-iuh-1.6.0/include/osmocom/ranap/ranap_common_cn.h:24:5: note: declared here
   24 | int ranap_cn_rx_co_decode(void *unused, ranap_message *message, uint8_t *data, size_t len)
      |     ^~~~~~~~~~~~~~~~~~~~~
make[3]: Leaving directory &#x27;/build/source/src/osmo-hnbgw&#x27;
make[2]: *** [Makefile:395: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [Makefile:467: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:399: all] Error 2</pre>
