From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modest: init at 0-unstable-2021-08-03
Date: Wed, 19 Nov 2025 23:00:36 +0000
Message-ID: <462886.c3554989927@nixpkgs.nixlore.dev>
In-Reply-To: <462886@nixpkgs.nixlore.dev>
References: <462886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462886#issuecomment-3554989927
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462886`
Commit: `5324e428b6b8a93a3587b752f20d931f275b08da`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- modest

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- modest

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- modest

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- modest

---

Error logs: `x86_64-darwin`

modest
<pre>/nix/var/nix/builds/nix-28957-288737999/source/source/mycss/selectors/function_parser.c/nix/var/nix/builds/nix-28957-288737999/source/source/mycss/selectors/function_parser.c::469469::57:57 : error: cast to smaller integer type &#x27;mycss_selectors_function_drop_type_t&#x27; (aka &#x27;enum mycss_selectors_function_drop_type&#x27;) from &#x27;void *&#x27; [-Werror,-Wvoid-pointer-to-enum-cast]error:
cast to smaller integer type &#x27;mycss_selectors_function_drop_type_t&#x27; (aka &#x27;enum mycss_selectors_function_drop_type&#x27;) from &#x27;void *&#x27; [-Werror,-Wvoid-pointer-to-enum-cast]
    469 |         mycss_469sel | ec t o r   s _ fmuynccstsi_osne_ldercotpo_rtsy_pfeu_ntc tdiroonp__dvraolp _=t ympyec_sts _dsreolpe_cvtaolr _=v amlyuces_sd_rsoepl(escetorl_evcatloure-_&gt;dvraolpu(es)e;le
c      t| or                                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~-
&gt;value);
      | /nix/var/nix/builds/nix-28957-288737999/source/include/mycss/selectors/value.h                                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~:
28:41: note: expanded from macro &#x27;mycss_selector_value_drop&#x27;
/nix/var/nix/builds/nix-28957-288737999/source/include/mycss/selectors/value.h:28:41:    28note:  | #expanded from macro &#x27;mycss_selector_value_drop&#x27;de
fine mycss_sele   c28t | o#rd_evfailnuee _mdyrcosps(_osbejl)e c(t(omry_cvsasl_usee_ldercotpo(rosb_jf)u n(c(tmiycss_seolne_cdtroorps__tfyupnec_tti)o(no_bdjr)o)
      |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
p_type_t)(obj))
      |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
1 error generated.
make[2]: *** [CMakeFiles/modest_shared.dir/build.make:989: CMakeFiles/modest_shared.dir/source/mycss/selectors/function_parser.c.o] Error 1
make[2]: *** [CMakeFiles/modest_static.dir/build.make:989: CMakeFiles/modest_static.dir/source/mycss/selectors/function_parser.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:122: CMakeFiles/modest_static.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:90: CMakeFiles/modest_shared.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

---

Error logs: `aarch64-darwin`

modest
<pre>/nix/var/nix/builds/nix-28976-4062081085/source/source/mycss/selectors/function_parser.c/nix/var/nix/builds/nix-28976-4062081085/source/source/mycss/selectors/function_parser.c::469469:57: error: cast to smaller integer type &#x27;mycss_selectors_function_drop_type_t&#x27; (aka &#x27;enum mycss_selectors_function_drop_type&#x27;) from &#x27;void *&#x27; [-Werror,-Wvoid-pointer-to-enum-cast]
:57: error:   469 |         mycss_selectors_function_dcast to smaller integer type &#x27;mycss_selectors_function_drop_type_t&#x27; (aka &#x27;enum mycss_selectors_function_drop_type&#x27;) from &#x27;void *&#x27; [-Werror,-Wvoid-pointer-to-enum-cast]rop_type_t dr
op_val = mycss_selector_value_drop(selector-&gt;value);
      |                                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/var/nix/builds/nix-28976-4062081085/source/include/mycss/selectors/value.h:28:41: note: expanded from macro &#x27;mycss_selector_value_drop&#x27;
   28 | #define mycss_selector_value_drop(obj) ((mycss_selectors_function_drop_type  _t469 |    ) (obj))
        mycss_selectors_funct| ion_drop_type_t drop_val = mycss_selec                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~tor_value_drop(s
elector-&gt;value);
      |                                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/var/nix/builds/nix-28976-4062081085/source/include/mycss/selectors/value.h:28:41: note: expanded from macro &#x27;mycss_selector_value_drop&#x27;
   28 | #define mycss_selector_value_drop(obj) ((mycss_selectors_function_drop_type_t)(obj))
      |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
1 error generated.
make[2]: *** [CMakeFiles/modest_shared.dir/build.make:989: CMakeFiles/modest_shared.dir/source/mycss/selectors/function_parser.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:90: CMakeFiles/modest_shared.dir/all] Error 2
make[2]: *** [CMakeFiles/modest_static.dir/build.make:989: CMakeFiles/modest_static.dir/source/mycss/selectors/function_parser.c.o] Error 1
make[1]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:122: CMakeFiles/modest_static.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
