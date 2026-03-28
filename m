From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ejabberd:_26.02_=E2=86=92_26.04?=
Date: Sat, 28 Mar 2026 05:56:04 +0000
Message-ID: <504293.c4147299130@nixpkgs.nixlore.dev>
In-Reply-To: <504293@nixpkgs.nixlore.dev>
References: <504293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504293#issuecomment-4147299130
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chuangzhu … `jiffy` is no longer in the rebar.lock. I assume it isn’t a dep?

```
Running phase: autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
...skipping...
chmod 755 ejabberd.init
tools/dl_invites_page_deps.sh: line 20: curl: command not found
make: *** [Makefile:236: priv/mod_invites/static/bootstrap/] Error 127
make: *** Waiting for unfinished jobs....
tools/dl_invites_page_deps.sh: line 20: curl: command not found
make: *** [Makefile:238: priv/mod_invites/static/jquery/] Error 127
===> Errors loading plugin configure_deps. Run rebar3 with DEBUG=1 set to see errors.
===> Errors loading plugin {pc,"~> 1.15.0"}. Run rebar3 with DEBUG=1 set to see errors.
===> Errors loading plugin {pc,"~> 1.15.0"}. Run rebar3 with DEBUG=1 set to see errors.
Ignoring deps...
===> App cache_tab is no longer needed and can be deleted.
===> App eimp is no longer needed and can be deleted.
===> App erlydtl is no longer needed and can be deleted.
===> App ezlib is no longer needed and can be deleted.
===> App fast_tls is no longer needed and can be deleted.
===> App fast_xml is no longer needed and can be deleted.
===> App fast_yaml is no longer needed and can be deleted.
===> App idna is no longer needed and can be deleted.
===> App jose is no longer needed and can be deleted.
===> App mqtree is no longer needed and can be deleted.
===> App p1_acme is no longer needed and can be deleted.
===> App p1_oauth2 is no longer needed and can be deleted.
===> App p1_utils is no longer needed and can be deleted.
===> App pkix is no longer needed and can be deleted.
===> App stringprep is no longer needed and can be deleted.
===> App stun is no longer needed and can be deleted.
===> App xmpp is no longer needed and can be deleted.
===> App yconf is no longer needed and can be deleted.
===> Analyzing applications...
===> Compiling ejabberd
```

I think it might be failing on getting Twitter Bootstrap & jQuery for `mod_invites` but doing that in the Makefile.
