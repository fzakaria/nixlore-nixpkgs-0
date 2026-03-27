From: "dinckelman" <dinckelman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/plasma-login-manager: Sessions are not read/listed correctly
Date: Fri, 27 Mar 2026 11:20:02 +0000
Message-ID: <503852.c4141903348@nixpkgs.nixlore.dev>
In-Reply-To: <503852@nixpkgs.nixlore.dev>
References: <503852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503852#issuecomment-4141903348
X-GitHub-Login: dinckelman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, so I see what's going on with the non-existing Plasma sessions - they end up in the wrapper because of plasma-workspace dependency. It not finding any _other_ sessions is weird though.

They do *technically* show up in the dropdown, but as the logs claim, any non-Plasma session i've tried yet comes up as "" invalid, when login is attempted
