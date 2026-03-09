From: "MaxMatti" <MaxMatti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mfcl8690cdwcupswrapper, mfcl8690cdwlpr
Date: Mon, 09 Mar 2026 20:52:14 +0000
Message-ID: <498351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498351
X-GitHub-Login: MaxMatti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce


```
$ nix-shell -p mfcl8690cdwlpr
$ nix-shell -p mfcl8690cdwcupswrapper
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
$ nix-shell -p mfcl8690cdwlpr                                                                                                                                                                                  1 ↵
these 2 derivations will be built:
  /nix/store/qq3a4axfmii9x3a8ydmdq75qzkhnd3j6-mfcl8690cdwlpr-1.3.0-0.i386.deb.drv
  /nix/store/x3glw1npr2md4lwnp8xk8vm5fq7z9gfz-mfcl8690cdwlpr-1.3.0-0.drv
building '/nix/store/qq3a4axfmii9x3a8ydmdq75qzkhnd3j6-mfcl8690cdwlpr-1.3.0-0.i386.deb.drv'...

trying http://download.brother.com/welcome/dlf103241/mfcl8690cdwlpr-1.3.0-0.i386.deb
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
  0      0   0      0   0      0      0      0           00:01              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
  0      0   0      0   0      0      0      0           00:01              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries 
Warning: left.
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
error: cannot download mfcl8690cdwlpr-1.3.0-0.i386.deb from any mirror
error: Cannot build '/nix/store/qq3a4axfmii9x3a8ydmdq75qzkhnd3j6-mfcl8690cdwlpr-1.3.0-0.i386.deb.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/5c038r17m7z6gz7hfbncz1l08vxy4hfl-mfcl8690cdwlpr-1.3.0-0.i386.deb
       Last 17 log lines:
       >
       > trying http://download.brother.com/welcome/dlf103241/mfcl8690cdwlpr-1.3.0-0.i386.deb
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0           00:01              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0      0   0      0   0      0      0      0           00:01              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download mfcl8690cdwlpr-1.3.0-0.i386.deb from any mirror
       For full logs, run:
         nix-store -l /nix/store/qq3a4axfmii9x3a8ydmdq75qzkhnd3j6-mfcl8690cdwlpr-1.3.0-0.i386.deb.drv
error: Cannot build '/nix/store/x3glw1npr2md4lwnp8xk8vm5fq7z9gfz-mfcl8690cdwlpr-1.3.0-0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5zmj0w5zhsmpcxj6ynqj0p5za69912qx-mfcl8690cdwlpr-1.3.0-0
$ nix-shell -p mfcl8690cdwcupswrapper                                                                                                                                                                          1 ↵
these 4 derivations will be built:
  /nix/store/m8z0382l2jzkhrgc7ckrbd0ayk0dd7n7-mfcl8690cdwcupswrapper-1.4.0-0.i386.deb.drv
  /nix/store/qq3a4axfmii9x3a8ydmdq75qzkhnd3j6-mfcl8690cdwlpr-1.3.0-0.i386.deb.drv
  /nix/store/x3glw1npr2md4lwnp8xk8vm5fq7z9gfz-mfcl8690cdwlpr-1.3.0-0.drv
  /nix/store/54csaq3i6jg448057hgwi3dbx01nkyfd-mfcl8690cdwcupswrapper-1.4.0-0.drv
building '/nix/store/m8z0382l2jzkhrgc7ckrbd0ayk0dd7n7-mfcl8690cdwcupswrapper-1.4.0-0.i386.deb.drv'...
building '/nix/store/qq3a4axfmii9x3a8ydmdq75qzkhnd3j6-mfcl8690cdwlpr-1.3.0-0.i386.deb.drv'...

trying http://download.brother.com/welcome/dlf103250/mfcl8690cdwcupswrapper-1.4.0-0.i386.deb
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed

trying http://download.brother.com/welcome/dlf103241/mfcl8690cdwlpr-1.3.0-0.i386.deb
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries 
Warning: left.
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries 
Warning: left.
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
error: cannot download mfcl8690cdwlpr-1.3.0-0.i386.deb from any mirror
error: Cannot build '/nix/store/qq3a4axfmii9x3a8ydmdq75qzkhnd3j6-mfcl8690cdwlpr-1.3.0-0.i386.deb.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/5c038r17m7z6gz7hfbncz1l08vxy4hfl-mfcl8690cdwlpr-1.3.0-0.i386.deb
       Last 17 log lines:
       >
       > trying http://download.brother.com/welcome/dlf103241/mfcl8690cdwlpr-1.3.0-0.i386.deb
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download mfcl8690cdwlpr-1.3.0-0.i386.deb from any mirror
       For full logs, run:
         nix-store -l /nix/store/qq3a4axfmii9x3a8ydmdq75qzkhnd3j6-mfcl8690cdwlpr-1.3.0-0.i386.deb.drv
error: Cannot build '/nix/store/x3glw1npr2md4lwnp8xk8vm5fq7z9gfz-mfcl8690cdwlpr-1.3.0-0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5zmj0w5zhsmpcxj6ynqj0p5za69912qx-mfcl8690cdwlpr-1.3.0-0
error: Cannot build '/nix/store/54csaq3i6jg448057hgwi3dbx01nkyfd-mfcl8690cdwcupswrapper-1.4.0-0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lv76wa3ivj5ggq3zmj231zilbv8sxqwi-mfcl8690cdwcupswrapper-1.4.0-0
```

### Additional context

Hydra reports HTTP status 500 when looking for either package:

```
500 Internal Server Error
DBIx::Class::Storage::DBI::_dbh_execute(): DBI Exception: DBD::Pg::st execute failed: ERROR: canceling statement due to statement timeout [for Statement "SELECT me.id, me.finished, me.timestamp, me.jobset_id, me.job, me.nixname, me.description, me.drvpath, me.system, me.license, me.homepage, me.maintainers, me.maxsilent, me.timeout, me.ischannel, me.iscurrent, me.priority, me.globalpriority, me.starttime, me.stoptime, me.iscachedbuild, me.buildstatus, me.size, me.closuresize, me.releasename, me.keep, me.notificationpendingsince FROM builds me LEFT JOIN buildoutputs buildoutputs ON buildoutputs.build = me.id WHERE ( buildoutputs.path ILIKE ? ) ORDER BY id desc LIMIT ?" with ParamValues: 1='%mfcl8690cdwlpr%', 2='10'] at /nix/store/95xqdy8zxys3255gpqdf0xgj0p1gn2aa-hydra-0.1.20260130.a9581bc/libexec/hydra/lib/Hydra/Controller/Root.pm line 545
```

### System metadata


```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.75, NixOS, 25.11 (Xantusia), 25.11.7198.71caefce12ba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/z9g260zjw29c18xgn57q4yark9is9qfg-nixos-25.11/nixos`
```

### Notify maintainers

No maintainers for both packages :-/

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498351
