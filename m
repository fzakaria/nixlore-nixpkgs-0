From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.formats.vimAtoms: init
Date: Mon, 29 Sep 2025 22:53:24 +0000
Message-ID: <442722.c3349311809@nixpkgs.nixlore.dev>
In-Reply-To: <442722@nixpkgs.nixlore.dev>
References: <442722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442722#issuecomment-3349311809
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please rename the commit message to the one i renamed your MR-title to.

sadly i have to report `nix build .#tests.pkgs-lib`  no longer succeeds.

```
--- /build/.attr-1x6zjlwynnphpbrp081y6p3m6wz9jgpsmk5rkz8h12vyp3a3v8nf   2025-09-29 22:51:27.016013941 +0000
+++ /nix/store/ypdx20rajsybhwk10hfx9vkgf435nrxl-test-format-vimAtoms    1970-01-01 00:00:01.000000000 +0000
@@ -1 +1 @@
-{"attrs":{"foo":"woot"},"false":v:false,"float":3.141001,"int":10,"list":[v:null,v:null],"mixed":[{"smallerFloats":[0.133641968,3.14]},{"foo":"woot"}],"null":v:null,"path":"/etc/noop","raw":{arg1, arg2 -> arg1 - arg2},"storePath":"/nix/store/noop.drv","str":"foo","true":v:true}
\ No newline at end of file
+{"attrs":{"foo":"woot"},"false":v:false,"float":3.141001,"int":10,"list":[v:null,v:null],"mixed":[{"smallerFloats":[0.133642,3.140000]},{"foo":"woot"}],"null":v:null,"path":"/etc/noop","raw":{arg1, arg2 -> arg1 - arg2},"storePath":"/nix/store/noop.drv","str":"foo","true":v:true}
\ No newline at end of file

Got different values than expected; diff above.
```
