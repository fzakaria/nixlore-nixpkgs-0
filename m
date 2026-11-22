From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.yaml: prevent line folding from corrupting long values
Date: Sun, 22 Nov 2026 21:05:04 +0000
Message-ID: <576748.c7085772639@nixpkgs.nixlore.dev>
In-Reply-To: <576748@nixpkgs.nixlore.dev>
References: <576748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576748#issuecomment-7085772639
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the build failure is a problem on my side:
> ```
> error: Cannot build '/nix/store/r4p2l55z64sbchf8v91li1y5gp9l449i-container-test-run-nezha.drv'.
>        Reason: missing system features
>        Required features: {nixos-test, uid-range}
>        Available features: {benchmark, big-parallel, kvm, nixos-test}
> ```

This is just because your nix config doesn't advertise that system feature.
