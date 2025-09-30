From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mdadm: 4.3 -> 4.4
Date: Tue, 30 Sep 2025 20:11:19 +0000
Message-ID: <438382.c3353642011@nixpkgs.nixlore.dev>
In-Reply-To: <438382@nixpkgs.nixlore.dev>
References: <438382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438382#issuecomment-3353642011
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `--bitmap=internal` flag to `mdadm --create`  calls in 2 tests as:

- `nixosTests.systemd-initrd-swraid: enable --bitmap=internal (fix interactive hang)`
- `nixosTests.installer.swraid: enable --bitmap=internal (fix interactive hang)`

Should pass the tests now.
