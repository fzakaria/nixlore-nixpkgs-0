From: "rkuklik" <rkuklik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: add support for kanidm unixd config v2
Date: Sun, 11 Jan 2026 13:33:31 +0000
Message-ID: <432765.c3734562504@nixpkgs.nixlore.dev>
In-Reply-To: <432765@nixpkgs.nixlore.dev>
References: <432765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432765#issuecomment-3734562504
X-GitHub-Login: rkuklik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry, I wrote that very poorly. Inside `group` and `passwd`, `kanidm` should be before `files` (and `compat`, which NixOS doesn't use AFAIK). You already ordered `group`, but not `passwd`, as seen [here](https://github.com/NixOS/nixpkgs/blob/ea151d082e70aad125e0614586623393b4aa520d/nixos/modules/services/security/kanidm.nix#L1057-L1058). Hopefully this clarifies it.
