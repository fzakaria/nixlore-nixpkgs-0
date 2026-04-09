From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxyman: 3.9.0 -> 3.10.0
Date: Thu, 09 Apr 2026 03:11:54 +0000
Message-ID: <502865.r4079483989@nixpkgs.nixlore.dev>
In-Reply-To: <502865@nixpkgs.nixlore.dev>
References: <502865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502865#pullrequestreview-4079483989
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

At first I thought this package did not work because it did not open a window when I run it in nix-shell. Anyway it actually works but I just need to set `TMPDIR=/tmp` (I think it is probably due to the socket path length too long problem of Chromium).

Reviewed-by: UlyssesZh <UlyssesZh@users.noreply.github.com>
