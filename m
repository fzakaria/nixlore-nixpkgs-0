From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nspawn-container: add "usr/bin"
Date: Fri, 22 May 2026 04:09:16 +0000
Message-ID: <522879.c4514899936@nixpkgs.nixlore.dev>
In-Reply-To: <522879@nixpkgs.nixlore.dev>
References: <522879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522879#issuecomment-4514899936
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build nixosTests.buildbot

```
error: Cannot build '/nix/store/q49fvc1c6a66cn5q8nm0wd7h0sqkfps1-vm-test-run-buildbot.drv'.
       Reason: required system or feature not available
       Required system: 'x86_64-linux' with features {kvm, nixos-test, uid-range}
       Current system: 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test}
```
