From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_ocamlPackages.uring:_2.7.0_=E2=86=92_2.15.0;_oc?= =?utf-8?q?amlPackages.eio:_1.3_=E2=86=92_1.4?=
Date: Wed, 27 May 2026 07:48:43 +0000
Message-ID: <524459.c4552542840@nixpkgs.nixlore.dev>
In-Reply-To: <524459@nixpkgs.nixlore.dev>
References: <524459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524459#issuecomment-4552542840
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very good question… & the answer appears to be yes:

```
File "lib_eio_linux/sched.ml", line 295, characters 17-18:
295 |     if result >= 0 then Suspended.continue k result
                       ^
Error: The constant 0 has type int but an expression was expected of type
         Uring.Res.t
```

I’m sure it’s on the Eio radar. Being the maintainer of both, I could append that commit here once it is ready & ping you again.
