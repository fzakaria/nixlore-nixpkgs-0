From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kmscon: 9.3.3 -> 9.3.4, nixos/kmscon: remove dependency on agetty
Date: Thu, 23 Apr 2026 14:37:02 +0000
Message-ID: <508807.r4163370555@nixpkgs.nixlore.dev>
In-Reply-To: <508807@nixpkgs.nixlore.dev>
References: <508807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508807#pullrequestreview-4163370555
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Booted my laptop with this, everything went well. Diff looks fine too.

aarch64 test failure seems to be due to ofBorg not having kvm, the test is really slow and then times out.

Reviewed-by: r-vdp <r-vdp@users.noreply.github.com>
