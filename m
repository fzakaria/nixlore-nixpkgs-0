From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixVersions.stable: nix_2_28 -> nix_2_31
Date: Mon, 22 Sep 2025 19:35:49 +0000
Message-ID: <440681.c3321091901@nixpkgs.nixlore.dev>
In-Reply-To: <440681@nixpkgs.nixlore.dev>
References: <440681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440681#issuecomment-3321091901
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
% nix-build --eval-system aarch64-linux -A nixVersions.stable.tests --keep-going
Finished at 21:33:53 after 21s
/nix/store/ndmcrr5h3m91rkhb1c3mrg5k5hxrqgnf-vm-test-run-nix-misc
/nix/store/yg5gkhnfrskc5cs37nkgnr0waq9s425p-test-nix-fallback-paths-version-equals-nix-stable
/nix/store/w5ciz0qrn28phr6r1ws28w2in02y9lbn-nixpkgs-lib-tests-nix-2.31.2
/nix/store/bdn6qsbrmy32gz07arydicma2rq2lsvb-check-pkg-config-nix
/nix/store/l7sysgkn2j0h18fly3v5fg84cj1jzq7d-vm-test-run-installer-simpleUefiSystemdBoot
/nix/store/fvr0r16yyaaszs60c4kc66gr4wj1p7n4-nix-src-version
/nix/store/22zzzhkh9r98r5bvvfk5rzv0c5malkcs-vm-test-run-nix-upgrade-2.31.2-2.31.2
nom-build --eval-system aarch64-linux -A nixVersions.stable.tests --keep-goin  8.72s user 2.27s system 51% cpu 21.510 total
```
