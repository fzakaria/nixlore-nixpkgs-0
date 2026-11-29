From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] gdm: 51.0 -> 51.2
Date: Sun, 29 Nov 2026 11:26:54 +0000
Message-ID: <594809.r6102660720@nixpkgs.nixlore.dev>
In-Reply-To: <594809@nixpkgs.nixlore.dev>
References: <594809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594809#pullrequestreview-6102660720
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested in a VM:
- Basic login and user switching with multiple users

Did not test smartcard or fingerprint as I currently don't have a setup to do so.

I don't expect any breakage, since we just branched off. I'll merge this in a few hours, but give some time if somebody wants to test those.

Reviewed-by: theCapypara <theCapypara@users.noreply.github.com>
