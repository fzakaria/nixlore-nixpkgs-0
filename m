From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc15: fix build on aarch64-darwin
Date: Mon, 29 Dec 2025 17:10:40 +0000
Message-ID: <461497.c3697061512@nixpkgs.nixlore.dev>
In-Reply-To: <461497@nixpkgs.nixlore.dev>
References: <461497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461497#issuecomment-3697061512
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, this broke `gcc14` and `gfortran14` on aarch64-darwin.  (only this combination of version+platform, I think)  The patches won't apply in that combination.  It may be easier to debug this on 25.11:
https://hydra.nixos.org/build/317399232/nixlog/2/tail
