From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/systemd-boot: switch to runTest
Date: Mon, 25 Aug 2025 21:25:06 +0000
Message-ID: <436897.c3221795004@nixpkgs.nixlore.dev>
In-Reply-To: <436897@nixpkgs.nixlore.dev>
References: <436897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436897#issuecomment-3221795004
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTests.systemd-boot.no-bootspec` is broken since https://github.com/NixOS/nixpkgs/pull/423933 was merged, all the others succeeded for me locally on `x86_64-linux`.
