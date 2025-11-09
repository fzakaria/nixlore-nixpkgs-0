From: "aljazerzen" <aljazerzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zensical: init at 0.0.15
Date: Sun, 09 Nov 2025 17:16:13 +0000
Message-ID: <460052.c3508538302@nixpkgs.nixlore.dev>
In-Reply-To: <460052@nixpkgs.nixlore.dev>
References: <460052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460052#issuecomment-3508538302
X-GitHub-Login: aljazerzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to re-implement [this](https://github.com/zensical/zensical/blob/master/scripts/prepare.py) in nix.

Basically, I need to include [github:zensical/zensical `dist/`](https://github.com/zensical/ui/tree/master/dist) as `python/zensical/templates/`.
