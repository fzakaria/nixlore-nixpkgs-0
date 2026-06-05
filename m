From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] kdePackages: various: split `doc` and `man` outputs (from `out`) for some applicable packages
Date: Fri, 05 Jun 2026 22:15:10 +0000
Message-ID: <528199.c4635997008@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199#issuecomment-4635997008
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like at most <20MiB of docs per package, iirc.

For example, `kate` is about `40.2MiB` total, of which `15.2MiB` are docs. Now it gets split ~ `25` + `15.2`.

Kwalletmanager has 1.2 out of 2.1 MiB in docs.

okular has `13.7` out of `21.4`.

kio-extras-kf5: 1.6 / 5.7.
