From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel: allow S.M.A.R.T monitoring
Date: Sat, 15 Nov 2025 15:55:32 +0000
Message-ID: <460730.c3536617789@nixpkgs.nixlore.dev>
In-Reply-To: <460730@nixpkgs.nixlore.dev>
References: <460730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460730#issuecomment-3536617789
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any specific reason for `mkForce` in `PrivateDevices`? I think modules should use `mkDefault` and `mkForce` should be almost strictly reserved for end user to override config when needed.
