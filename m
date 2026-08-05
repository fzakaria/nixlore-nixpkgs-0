From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {lixPackageSets.*.,}npb: init at 0-unstable-2026-07-27
Date: Wed, 05 Aug 2026 17:22:24 +0000
Message-ID: <546792.c5195020782@nixpkgs.nixlore.dev>
In-Reply-To: <546792@nixpkgs.nixlore.dev>
References: <546792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546792#issuecomment-5195020782
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```ShellSession
$ git range-diff d9e319cd8262^ d9e319cd8262 004056d165e3
1:  d9e319cd8262 ! 1:  004056d165e3 {lixPackageSets.*.,}npb: init at 0-unstable-2026-07-27
    @@ pkgs/by-name/np/npb/package.nix (new)
     +  npb-unwrapped,
     +
     +  git,
    -+  net-tools,
     +  nix,
     +  nix-eval-jobs,
     +  nix-output-monitor,
    @@ pkgs/by-name/np/npb/package.nix (new)
     +      nix-eval-jobs
     +      nix-output-monitor
     +      git
    -+      net-tools
     +    ];
     +  };
     +
```
