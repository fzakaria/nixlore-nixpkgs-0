From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-nspawn: Refactor options and output
Date: Sun, 25 Oct 2026 18:21:31 +0000
Message-ID: <512577.c6401400785@nixpkgs.nixlore.dev>
In-Reply-To: <512577@nixpkgs.nixlore.dev>
References: <512577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512577#issuecomment-6401400785
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran `nixosTests.systemd-nspawn`, and it failed with:
```
vm-test-run-systemd-nspawn> !!! Test "renamed options generate the expected .nspawn file" failed with error: "missing 'Boot=1' in:
vm-test-run-systemd-nspawn> [Exec]
vm-test-run-systemd-nspawn> Boot=true
vm-test-run-systemd-nspawn>
vm-test-run-systemd-nspawn>
vm-test-run-systemd-nspawn> [Files]
vm-test-run-systemd-nspawn> Bind=/home/alice
vm-test-run-systemd-nspawn>
vm-test-run-systemd-nspawn>
vm-test-run-systemd-nspawn> [Network]
vm-test-run-systemd-nspawn> Private=true
vm-test-run-systemd-nspawn>
vm-test-run-systemd-nspawn> "
```
