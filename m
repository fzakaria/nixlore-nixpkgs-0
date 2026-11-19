From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.yaml: prevent line folding from corrupting long values
Date: Thu, 19 Nov 2026 21:12:07 +0000
Message-ID: <576748.c7022354636@nixpkgs.nixlore.dev>
In-Reply-To: <576748@nixpkgs.nixlore.dev>
References: <576748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576748#issuecomment-7022354636
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the build failure is a problem on my side:
```
error: Cannot build '/nix/store/r4p2l55z64sbchf8v91li1y5gp9l449i-container-test-run-nezha.drv'.
       Reason: missing system features
       Required features: {nixos-test, uid-range}
       Available features: {benchmark, big-parallel, kvm, nixos-test}
```
