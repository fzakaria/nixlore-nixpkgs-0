From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Thu, 05 Feb 2026 13:29:21 +0000
Message-ID: <481927.c3853669240@nixpkgs.nixlore.dev>
In-Reply-To: <481927@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#issuecomment-3853669240
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix build -L -f . pdfding.passthru.tests --print-out-paths --keep-going
/nix/store/p04rs16yi3p65kcsvhamz2l04pa5dbww-vm-test-run-PdfDing-postgres
/nix/store/w1ck8s3llnhp9qzpxg4n70kxl9m38ics-vm-test-run-PdfDing-s3-backups
/nix/store/2k3pj6x3kf11qmzcs4cyx8arzpsi1k67-vm-test-run-PdfDing-e2e-tests
/nix/store/w8x0vfk4z7444mcj4711bfqlyigch1np-vm-test-run-PdfDing-sqlite
```
