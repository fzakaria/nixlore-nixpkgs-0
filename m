From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: build driver with kernelModuleMakeFlags
Date: Thu, 10 Dec 2026 14:55:29 +0000
Message-ID: <580470.c7590111295@nixpkgs.nixlore.dev>
In-Reply-To: <580470@nixpkgs.nixlore.dev>
References: <580470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580470#issuecomment-7590111295
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought I'd check how sysdig works on nixos-26.05 to have a reference before checking if this PR is a complete fix for nixpkgs-unstable / nixos-26.11, but on the old stable it crashes on startup:

```
$ sudo sysdig 
*** buffer overflow detected ***: terminated
Aborted                    sudo sysdig
```

(Same with `csysdig`.)
