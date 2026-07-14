From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] luaPackages: update on 2026-07-13
Date: Tue, 14 Jul 2026 07:55:48 +0000
Message-ID: <541516.c4966678475@nixpkgs.nixlore.dev>
In-Reply-To: <541516@nixpkgs.nixlore.dev>
References: <541516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541516#issuecomment-4966678475
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a test failure
```
knot-resolver_5> ...6/knot-resolver-5.7.6/modules/http/test_tls/tls.test.lua:25: unable to bind a port for HTTP module (1000 attempts)
  knot-resolver_5> stack traceback:
  knot-resolver_5>        [C]: in function 'assert'
  knot-resolver_5>        ...6/knot-resolver-5.7.6/modules/http/test_tls/tls.test.lua:25: in function 'setup_module'
  knot-resolver_5>        ...6/knot-resolver-5.7.6/modules/http/test_tls/tls.test.lua:61: in function <...6/knot-resolver-5.7.6/modules/http/test_tls/tls.test.lua:60>
  knot-resolver_5>        [C]: in function 'xpcall'
  knot-resolver_5>        ...13898036/knot-resolver-5.7.6/tests/config/test_utils.lua:5: in function 'runtest'
  knot-resolver_5>        ...98036/knot-resolver-5.7.6/build/../tests/config/test.cfg:42: in function <...98036/knot-resolver-5.7.6/build/../tests/config/test.cfg:35>
```
