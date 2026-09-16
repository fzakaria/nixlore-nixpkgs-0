From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: enable startSession for run0
Date: Wed, 16 Sep 2026 03:13:58 +0000
Message-ID: <553446.c5691490513@nixpkgs.nixlore.dev>
In-Reply-To: <553446@nixpkgs.nixlore.dev>
References: <553446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553446#issuecomment-5691490513
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to isolate it but systemd hash and stc hash were unchanged between the two machines, so I kept looking and checked the pam config and found the effects of this change. I stopped looking after that, but it would probably have to be a configuration thing if anything.
