From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-cli: rename from lnreader
Date: Wed, 18 Mar 2026 14:32:00 +0000
Message-ID: <499254.r3968282933@nixpkgs.nixlore.dev>
In-Reply-To: <499254@nixpkgs.nixlore.dev>
References: <499254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499254#pullrequestreview-3968282933
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This means that the `lnreader` name will throw a confusing error that doesn't tell users why it changed if it is in there configuration already. You should add an alias in `pkgs/top-level/aliases.nix`, with a message like this one: 

https://github.com/NixOS/nixpkgs/blob/95bf4ea089b3e3af92d1f7d9a3a00d3bc5384afc/pkgs/top-level/aliases.nix#L265
