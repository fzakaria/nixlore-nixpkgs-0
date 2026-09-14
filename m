From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/rsnapshot: init
Date: Mon, 14 Sep 2026 08:14:21 +0000
Message-ID: <563092.c5661013216@nixpkgs.nixlore.dev>
In-Reply-To: <563092@nixpkgs.nixlore.dev>
References: <563092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563092#issuecomment-5661013216
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have the logs for the failure? I'm not able to reproduce it
> 
> You'll likely have to do the setup required for nspawn container based nixos tests if you haven't already: https://nixos.org/manual/nixos/unstable/#sec-running-nixos-tests-requirements

Hi,

That what have do : 


`nix-build -A nixosTests.rsnapshot`

```
error: Cannot build '/nix/store/z20a9dzl2cdh86y9dsb258f03kxjdhl5-container-test-run-rsnapshot.drv'.
       Reason: missing system features
       Required features: {nixos-test, uid-range}
       Available features: {benchmark, big-parallel, kvm, nixos-test}
```

Best Regards
