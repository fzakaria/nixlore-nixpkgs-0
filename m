From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beans: init at 0.4.0
Date: Mon, 19 Jan 2026 18:20:42 +0000
Message-ID: <481702.c3769626687@nixpkgs.nixlore.dev>
In-Reply-To: <481702@nixpkgs.nixlore.dev>
References: <481702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481702#issuecomment-3769626687
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you make use of the finalAttrs pattern ? See : [finalAttrs vs rec](https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370)
Example : [use finalAttrs pattern](https://github.com/NixOS/nixpkgs/pull/480854/commits/d1d81193d5777b653b7af5dfc3195330ce925ca4)
Also: [buildGoModule](https://nixos.org/manual/nixpkgs/stable/#ex-buildGoModule)
