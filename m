From: "PRESFIL" <PRESFIL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throne: 1.0.13 -> 1.1.2
Date: Sun, 22 Mar 2026 06:26:04 +0000
Message-ID: <489883.c4105658165@nixpkgs.nixlore.dev>
In-Reply-To: <489883@nixpkgs.nixlore.dev>
References: <489883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489883#issuecomment-4105658165
X-GitHub-Login: PRESFIL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I copied the entire package source and called `callPackage` (don't know how to patch `nixpkgs` inside flake):

```
error: Cannot build '/nix/store/3jgqaghfk0p6qwwsbzx26jgd0kwwd96b-ensure-all-wrappers-paths-exist.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/gy894as6jn2pvl0scj0vcafqx6xppny2-ensure-all-wrappers-paths-exist
       Last 4 log lines:
       > Checking that Nix store paths of all wrapped programs exist... FAIL
       > The path /nix/store/bd7j2d9nim3gphsn84s2yql8zwr41mhp-throne-1.1.0/share/throne/Core does not exist!
       > Please, check the value of `security.wrappers."throne-core".source`.
       >
       For full logs, run:
         nix log /nix/store/3jgqaghfk0p6qwwsbzx26jgd0kwwd96b-ensure-all-wrappers-paths-exist.drv
```

Maybe update `throne` to 1.1.1 in one go?
