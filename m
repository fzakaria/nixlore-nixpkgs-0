From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/goupile: init; goupile: init at 3.12.1
Date: Thu, 19 Mar 2026 06:13:45 +0000
Message-ID: <470416.c4088058920@nixpkgs.nixlore.dev>
In-Reply-To: <470416@nixpkgs.nixlore.dev>
References: <470416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470416#issuecomment-4088058920
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failure on aarch64-Linux is due to missing configuration for nixos features in the runner. It can be fixed by adding a github actions environment variable named EXTRA_NIX_CONFIG

With value `system-features = nixos-test benchmark big-parallel kvm uid-range`

Goupile is Linux only for now.
