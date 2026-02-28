From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colorfuldarkglobal6-kde: Porting plasma theme
Date: Sat, 28 Feb 2026 20:40:50 +0000
Message-ID: <495221.c3977772377@nixpkgs.nixlore.dev>
In-Reply-To: <495221@nixpkgs.nixlore.dev>
References: <495221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495221#issuecomment-3977772377
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$out/share/icons/Colorful-Dark` appears to be empty, and you seem to have placed the package in two places. 

Additionally, you still need to rebase to combine your two package init commits, and reorder them to put the maintainer commit first. I don't use Plasma myself, so I can't give further review on the output structure.

EDIT: your maintainer list commit seems to have been deleted, fyi that needs to come before the package init
