From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: improve forceImportRoot docs
Date: Thu, 19 Nov 2026 04:53:23 +0000
Message-ID: <590151.c7000095530@nixpkgs.nixlore.dev>
In-Reply-To: <590151@nixpkgs.nixlore.dev>
References: <590151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590151#issuecomment-7000095530
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened https://github.com/NixOS/nixpkgs/pull/590221 to add an option to export on shutdown and enable it in the installer by default. I think this should resolve the main use case for force import (forgetting to `zpool export` after a new installation) and give opt-in to always export, which is better than forced import. It doesn’t obviate the need for force import entirely, but probably by default it does.

(I also did minimal reword of these docs there…but see comment on that PR)
