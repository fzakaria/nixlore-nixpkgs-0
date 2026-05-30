From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] brlcad: 7.38.2 -> 7.42.2
Date: Sat, 30 May 2026 04:01:33 +0000
Message-ID: <515775.c4581591003@nixpkgs.nixlore.dev>
In-Reply-To: <515775@nixpkgs.nixlore.dev>
References: <515775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515775#issuecomment-4581591003
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not build in hydra: https://hydra.nixos.org/build/329555614
It got `Output limit exceeded` error.
However, I just checked the output size locally with both `du -h` and `nix-store --query --size`, and it's only around 550MB.
I don't know if hydra really has such low limit of output size. Anyone has idea about this?
