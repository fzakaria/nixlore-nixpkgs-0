From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel-agent: Enable systemd monitoring
Date: Sat, 07 Feb 2026 06:30:14 +0000
Message-ID: <461327.c3863717903@nixpkgs.nixlore.dev>
In-Reply-To: <461327@nixpkgs.nixlore.dev>
References: <461327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461327#issuecomment-3863717903
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a quick question. What would happen if both `environmentFile` and `environment` are defined? The code currently only checks `environment.SKIP_SYSTEMD`. I personally don't see any sensitive info in `environment` that justifies a `sops-nix` + `environmentFile` setup, but hypothetically if someone did use it, how should we handle it?
