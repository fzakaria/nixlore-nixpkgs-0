From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: steamcmd
Date: Mon, 28 Jul 2025 23:57:45 +0000
Message-ID: <429222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429222
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

nix-shell -p steamcmd

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
building '/nix/store/avvngb22j1s6wi77j0g2lskcdq4qa060-steam_1.0.0.82.tar.gz.drv'...
building '/nix/store/96sah4ixsvrll38rc5kk2c2flcllh7hy-steamcmd_linux.tar.gz.drv'...

trying https://repo.steampowered.com/steam/archive/stable/steam_1.0.0.82.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://web.archive.org/web/20240521141411/https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 403
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 403
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries 
Warning: left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 403
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
100 2371k  100 2371k    0     0   418k      0  0:00:05  0:00:05 --:--:--  607k
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 403
error: cannot download steam_1.0.0.82.tar.gz from any mirror
error: builder for '/nix/store/avvngb22j1s6wi77j0g2lskcdq4qa060-steam_1.0.0.82.tar.gz.drv' failed with exit code 1;
       last 17 log lines:
       >
       > trying https://repo.steampowered.com/steam/archive/stable/steam_1.0.0.82.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 403
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 403
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 403
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 403
       > error: cannot download steam_1.0.0.82.tar.gz from any mirror
       For full logs, run:
         nix-store -l /nix/store/avvngb22j1s6wi77j0g2lskcdq4qa060-steam_1.0.0.82.tar.gz.drv
error: 1 dependencies of derivation '/nix/store/05zm8fq9f8asly8zp7qnvfj8rfb8c3jz-steam-unwrapped-1.0.0.82.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mgvr8dj321kvv620i3nxnyls8kvks1f5-steam-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n9swvwmg2wx8bv6rbfmifsf0w9ywwqxj-steamcmd-20180104.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.7-zen1, NixOS, 25.05 (Warbler), 25.05.807117.13e8d35b7d60`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05, unstable"`
 - nixpkgs: `/nix/store/yf1rhd7d64n10apyld8w1lna07l82bxi-nixos-25.05/nixos`

### Notify maintainers

@tadfisher 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/429222
