From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: remove usage of CSC_IDENTITY_AUTO_DISCOVERY
Date: Sun, 14 Jun 2026 16:21:00 +0000
Message-ID: <523621.c4702339614@nixpkgs.nixlore.dev>
In-Reply-To: <523621@nixpkgs.nixlore.dev>
References: <523621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523621#issuecomment-4702339614
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done rebasing.

Note to self: When backporting the changes in bitwarden-desktop, don't forget to add the `-c.mac.identity=null` back, since that hasn't been backported.
