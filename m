From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mender-artifact: init at 4.2.0
Date: Thu, 22 Jan 2026 18:27:45 +0000
Message-ID: <482741.c3786017134@nixpkgs.nixlore.dev>
In-Reply-To: <482741@nixpkgs.nixlore.dev>
References: <482741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482741#issuecomment-3786017134
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi ! You don't want to be maintainer of the package ? Why disabling the check phase ?
Also you should use the `finalAttrs` pattern. See: [finalAttrs vs rec](https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370)
Example : [example commit](https://github.com/NixOS/nixpkgs/pull/480854/commits/d1d81193d5777b653b7af5dfc3195330ce925ca4)
