From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmp2-abrmd: Fix hash after upstream re-tagging
Date: Mon, 07 Dec 2026 20:50:47 +0000
Message-ID: <598609.c7495732712@nixpkgs.nixlore.dev>
In-Reply-To: <598609@nixpkgs.nixlore.dev>
References: <598609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598609#issuecomment-7495732712
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Upstream retagged 3.1.0 from d2aa554c812341e76f396f591e020e62cd947f7f to 4e8ca0945d8674fbf306b53326010c0ef21b93da.
> 
> 😠

All too common, I'm afraid. But I inspected the diff (link in OP) and there doesn't seem to be any major changes in behaviour. Also, because rebuild numbers were lower than expected I rebased it to merge against `master`.
