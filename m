From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation: avoid build failure with large activation script
Date: Sun, 28 Dec 2025 23:43:30 +0000
Message-ID: <474379.c3695143725@nixpkgs.nixlore.dev>
In-Reply-To: <474379@nixpkgs.nixlore.dev>
References: <474379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474379#issuecomment-3695143725
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64-linux test fails with exactly the same error message without this commit as well, so I don't think that that failure is related to this change.
