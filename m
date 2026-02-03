From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: Use systemd-tpm2-clear.service only if withTpm2Units
Date: Tue, 03 Feb 2026 12:27:39 +0000
Message-ID: <485842.r3744977341@nixpkgs.nixlore.dev>
In-Reply-To: <485842@nixpkgs.nixlore.dev>
References: <485842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485842#pullrequestreview-3744977341
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for catching that, change looks good.

 (TIL: `toString` just flattens lists, which is how the wrong `optional` "worked" before)

Reviewed-by: WilliButz <WilliButz@users.noreply.github.com>
