From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.25.2 -> 1.25.3
Date: Tue, 22 Jul 2025 10:25:36 +0000
Message-ID: <427413.c3102109242@nixpkgs.nixlore.dev>
In-Reply-To: <427413@nixpkgs.nixlore.dev>
References: <427413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427413#issuecomment-3102109242
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### x86_64-linux
```
[johnrtitor@build01:~]$ nix build --print-out-paths github:nixos/nixpkgs/refs/pull/427413/merge#nixosTests.bcachefs
/nix/store/z185w7y4jlyfcrbdynngawqcvdv8kygf-vm-test-run-bcachefs
```
### aarch64-linux
```
[johnrtitor@build05:~]$ nix build --print-out-paths github:nixos/nixpkgs/refs/pull/427413/merge#nixosTests.bcachefs
/nix/store/zj5x5kgpvvyhi9f6ipfyfg8xcca1vlf8-vm-test-run-bcachefs
```
