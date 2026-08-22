From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] R updates
Date: Sat, 22 Aug 2026 06:42:32 +0000
Message-ID: <552051.rc3835416823@nixpkgs.nixlore.dev>
In-Reply-To: <552051.rc3827345541@nixpkgs.nixlore.dev>
References: <552051@nixpkgs.nixlore.dev> <552051.rc3827345541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552051#discussion_r3835416823
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/r/R/package.nix b/pkgs/by-name/r/R/package.nix

Nope
```

❌ github:NixOS/nixpkgs/7fa5f841799bfa29c26a781e179712d14dcaf8eb#R
error: Cannot build '/nix/store/4dm8gkci8ihjkyvj4w5sbygv7y8ib04p-R-4.6.1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/nk6367py6zqkxbylh4xhzk7shc8zw569-R-4.6.1-man
         /nix/store/pb5r46dni37pc1pm8s08d5zw0wwyzfra-R-4.6.1-tex
         /nix/store/v196f4285rdxzq4ycwsmr36a10pykx6v-R-4.6.1
       Last 25 log lines:
       > +   top <- tktoplevel()
       > +   (ww <- tryCatch(tkpack.slaves(top), warning=identity))
       > +   if(package_version(tcltk::tclVersion()) >= "8.6")
       > +       stopifnot(exprs = {
       > +           inherits(ww, "deprecatedWarning")
       > +           identical(ww$new, "tkpack.child")
       > +       })
       > +   detach("package:tcltk", unload=TRUE)
       > + })
       > Loading required package: tcltk
       > make[3]: *** [Makefile.common:118: reg-tests-1e.Rout] Error 1
       > make[3]: *** Waiting for unfinished jobs....
       > running code in 'p-qbeta-strict-tst.R' ... OK
       > running code in 'reg-examples2.R' ... OK
       > running code in 'd-p-q-r-tst-2.R' ... OK
       > running code in 'reg-tests-1c.R' ... OK
       > running code in 'reg-tests-1d.R' ... OK
       > running code in 'reg-examples1.R' ... OK
       > running code in 'reg-packages.R' ... OK
       > make[3]: Leaving directory '/nix/var/nix/builds/nix-1222-1775793094/R-4.6.1/tests'
       > make[2]: *** [Makefile.common:325: test-Reg] Error 2
       > make[2]: Leaving directory '/nix/var/nix/builds/nix-1222-1775793094/R-4.6.1/tests'
       > make[1]: *** [Makefile.common:196: test-all-basics] Error 1
       > make[1]: Leaving directory '/nix/var/nix/builds/nix-1222-1775793094/R-4.6.1/tests'
       > make: *** [Makefile:310: check] Error 2
       For full logs, run:
         nix log /nix/store/4dm8gkci8ihjkyvj4w5sbygv7y8ib04p-R-4.6.1.drv
brodrigues@Mac ~ % 

```
