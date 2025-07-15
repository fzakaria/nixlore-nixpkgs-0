From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limine: 9.4.0 -> 9.5.0, limine-install: fix profile enumeration
Date: Tue, 15 Jul 2025 08:18:25 +0000
Message-ID: <425159.c3072620161@nixpkgs.nixlore.dev>
In-Reply-To: <425159@nixpkgs.nixlore.dev>
References: <425159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425159#issuecomment-3072620161
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/refs/pull/425159/merge#nixosTests.limine.checksum --print-out-paths
/nix/store/zlx8j4pq0hhhwq8p3snakdmwjzaz16g5-vm-test-run-checksum

[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/refs/pull/425159/merge#nixosTests.limine.bios --print-out-paths
/nix/store/nbi8zd6mlpcnzsyw4a5qj8pvzmmjp6d0-vm-test-run-bios

[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/refs/pull/425159/merge#nixosTests.limine.secureBoot --print-out-paths
/nix/store/8apc3pdhw2nzrpx1dfdf0svfh7dvzhrb-vm-test-run-secureBoot

[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/refs/pull/425159/merge#nixosTests.limine.specialisations --print-out-paths
/nix/store/p59idispznrxfzc3jcw1kw24dni7y273-vm-test-run-specialisations


[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/refs/pull/425159/merge#nixosTests.limine.uefi --print-out-paths
/nix/store/ympw65y5chfp20rdj11sfp8i3sjn6c7a-vm-test-run-uefi
```
