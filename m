From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ragit: init at 0.4.5
Date: Thu, 15 Jan 2026 21:08:42 +0000
Message-ID: <479829.c3756871556@nixpkgs.nixlore.dev>
In-Reply-To: <479829@nixpkgs.nixlore.dev>
References: <479829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479829#issuecomment-3756871556
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479829`
Commit: `f3c348ad010ebb6a2e2d02d9919ea5d7b3974983`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ragit

  :white_check_mark: 1 package built:

- nixpkgs-manual
```
 ⋮ 
┃        > structuredAttrs is enabled
┃        >
┃        > trying https://github.com/baehyunsol/ragit/archive/refs/tags/0.4.5.tar.gz
┃        >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
┃        >                                  Dload  Upload   Total   Spent    Left  Speed
┃        >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
┃        >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
┃        > curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
┃        > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
┃        >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
┃        >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
┃        > curl: (22) The requested URL returned error: 404
┃        > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
┃        > Warning: left.
┃        >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
┃        >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
┃        > curl: (22) The requested URL returned error: 404
┃        > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
┃        >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
┃        >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
┃        > curl: (22) The requested URL returned error: 404
┃        > error: cannot download source from any mirror
┃        For full logs, run:
┃          nix log /nix/store/ca5cz77y4w95wd10g51g94dw6a0r8n8r-source.drv
```
I think the tag (and changelog) were fine before the force push.
