From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lpips: init at 0.1.4
Date: Thu, 22 Jan 2026 20:25:27 +0000
Message-ID: <482751.c3786541181@nixpkgs.nixlore.dev>
In-Reply-To: <482751@nixpkgs.nixlore.dev>
References: <482751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482751#issuecomment-3786541181
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should use the finalAttrs pattern. See: https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370
Example : [example commit](https://github.com/NixOS/nixpkgs/pull/480854/commits/d1d81193d5777b653b7af5dfc3195330ce925ca4)
