From: "w-lfchen" <w-lfchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obsidian: fix app icon for linux, adopt
Date: Wed, 01 Apr 2026 12:40:46 +0000
Message-ID: <505535.r4043922343@nixpkgs.nixlore.dev>
In-Reply-To: <505535@nixpkgs.nixlore.dev>
References: <505535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505535#pullrequestreview-4043922343
X-GitHub-Login: w-lfchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream uses electron 39, as per [their patch notes](https://obsidian.md/changelog/2026-03-23-desktop-v1.12.7/).
it might be simpler to pin the electron version as we have in the past, see #380617.

i don't have a strong opinion on which option is better, though i would prefer to have a comment with the patch describing when it can be removed/why it was added
