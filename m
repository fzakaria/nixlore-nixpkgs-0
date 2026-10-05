From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: RFC: change `Machine.systemctl` to use `Machine.succeed`
Date: Mon, 05 Oct 2026 08:47:18 +0000
Message-ID: <440661.c5991145578@nixpkgs.nixlore.dev>
In-Reply-To: <440661@nixpkgs.nixlore.dev>
References: <440661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440661#issuecomment-5991145578
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, my point is, I can see valid uses of `machine.systemctl()` where failures are allowed or even expected, so my proposal is to keep that, but gated behind some flag.
