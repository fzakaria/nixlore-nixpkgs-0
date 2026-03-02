From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fwupd: 2.0.19 -> 2.1.1
Date: Mon, 02 Mar 2026 16:40:21 +0000
Message-ID: <494991.r3877314137@nixpkgs.nixlore.dev>
In-Reply-To: <494991@nixpkgs.nixlore.dev>
References: <494991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494991#pullrequestreview-3877314137
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I ran fwupdtool from the nix-review result file and it could enumerate my devices and update my USB camera firmware from LVFS.

May be good to make the system use this and do a full BIOS update, but the changes upstream are small, I'm not too concerned about merging. Also I don't see any new open/closed issues upstream related to this release.

Reviewed-by: JohnAZoidberg <JohnAZoidberg@users.noreply.github.com>
