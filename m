From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_prometheus:_Move_assets_to_npmBuildPackage;_3.8?= =?utf-8?q?.0_=E2=86=92_3.8.1?=
Date: Wed, 17 Dec 2025 10:06:48 +0000
Message-ID: <454900.r3586959766@nixpkgs.nixlore.dev>
In-Reply-To: <454900@nixpkgs.nixlore.dev>
References: <454900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454900#pullrequestreview-3586959766
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
[nix-shell:~/.cache/nixpkgs-review/pr-454900-1/nixpkgs]$ nix-build -A nixosTests.prometheus
/nix/store/csh6lig6g60l56hggz9bsxnjzbrglq97-vm-test-run-prometheus-alertmanager
/nix/store/0djhhmfxqixh31xnghajaa1q7z34b112-vm-test-run-alertmanager-ntfy
/nix/store/vs3qclac94gmipvbkkfaprm6gcy81rqh-vm-test-run-prometheus-config-reload
/nix/store/xsf3cqwxkw7aq51pnda4ml48gdpyjqsy-vm-test-run-prometheus-federation
/nix/store/kzcypwwapq06idhymkvzgpysisgl0zdx-vm-test-run-prometheus-pair
/nix/store/wsgnzdbl9d1rysaj2qb61pnz20a449i1-vm-test-run-prometheus-pushgateway
/nix/store/3dz7562r37wjvr4ynhlgy5amffc23g72-vm-test-run-prometheus-remote-write
/nix/store/1780d7g0qjjlhs5gc13gk5a4gc25pg24-vm-test-run-prometheus-ui
```

Reviewed-by: kirillrdy <kirillrdy@users.noreply.github.com>
