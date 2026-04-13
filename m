From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/: fix various tests after #500271's dovecot changes
Date: Mon, 13 Apr 2026 10:23:03 +0000
Message-ID: <509499.c4235652969@nixpkgs.nixlore.dev>
In-Reply-To: <509499@nixpkgs.nixlore.dev>
References: <509499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509499#issuecomment-4235652969
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might also need to set enablePAM = true for each of these to get them to actually build. But eval is more important first ig
