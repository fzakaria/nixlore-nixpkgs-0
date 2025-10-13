From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {spandsp,spandsp3}: Enable tests, adopt
Date: Mon, 13 Oct 2025 18:41:31 +0000
Message-ID: <451464.r3332663843@nixpkgs.nixlore.dev>
In-Reply-To: <451464@nixpkgs.nixlore.dev>
References: <451464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451464#pullrequestreview-3332663843
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Both packages are broken on aarch64-darwin and can no longer be cross compiled.

- [X] pkgs.spandsp (x86_64-linux)
- [X] pkgs.spandsp (aarch64-linux)
- [x] pkgs.spandsp (aarch64-darwin) [spandsp-0.0.6-darwin.log](https://github.com/user-attachments/files/22890926/spandsp-0.0.6-darwin.log)
- [x] pkgsCross.riscv64.spandsp (x86_64-linux) [spandsp-riscv64-unknown-linux-gnu-0.0.6.log](https://github.com/user-attachments/files/22890981/spandsp-riscv64-unknown-linux-gnu-0.0.6.log)

- [X] pkgs.spandsp3 (x86_64-linux)
- [X] pkgs.spandsp3 (aarch64-linux)
- [x] pkgs.spandsp3 (aarch64-darwin) [spandsp-3.0.0-darwin.log](https://github.com/user-attachments/files/22890919/spandsp-3.0.0-darwin.log)
- [x] pkgsCross.riscv64.spandsp3 (x86_64-linux) [spandsp-riscv64-unknown-linux-gnu-3.0.0.log](https://github.com/user-attachments/files/22890986/spandsp-riscv64-unknown-linux-gnu-3.0.0.log)
