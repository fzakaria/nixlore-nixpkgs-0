From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: replace os.system with subprocess.run
Date: Mon, 13 Jul 2026 09:14:17 +0000
Message-ID: <541270.c4956334726@nixpkgs.nixlore.dev>
In-Reply-To: <541270@nixpkgs.nixlore.dev>
References: <541270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541270#issuecomment-4956334726
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5f60c00`](https://github.com/Defelo/nixpkgs-review-gha/commit/5f60c005cbf4fa124091567bfe7aa21cedc453a6))

Command: `nixpkgs-review pr 541270 -p nixosTests.limine -p nixosTests.ghostunnel -p nixosTests.haproxy -p nixosTests.ec2-image -p nixosTests.boot.biosCdrom -p nixosTests.boot.biosNetboot -p nixosTests.boot.biosUsb -p nixosTests.boot.uefiCdrom -p nixosTests.boot.uefiNetboot -p nixosTests.boot.uefiUsb --build-args "-j 1"`
Commit: [`6b43ef5161987ab468fc7d9cabcd53e6420ad5f4`](https://github.com/NixOS/nixpkgs/commit/6b43ef5161987ab468fc7d9cabcd53e6420ad5f4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b43ef5161987ab468fc7d9cabcd53e6420ad5f4..pull/541270/head))
Merge: [`d176c31e940357816fab3516eca8122362c7ad73`](https://github.com/NixOS/nixpkgs/commit/d176c31e940357816fab3516eca8122362c7ad73)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/29236394487/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 16 tests built:

- nixosTests.boot.biosCdrom
- nixosTests.boot.biosNetboot
- nixosTests.boot.biosUsb
- nixosTests.boot.uefiCdrom
- nixosTests.boot.uefiNetboot
- nixosTests.boot.uefiUsb
- nixosTests.ec2-image
- nixosTests.ghostunnel
- nixosTests.haproxy
- nixosTests.limine.additionalFiles
- nixosTests.limine.bios
- nixosTests.limine.checksum
- nixosTests.limine.distroName
- nixosTests.limine.secureBoot
- nixosTests.limine.specialisations
- nixosTests.limine.uefi
